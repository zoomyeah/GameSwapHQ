-- GameSwapHQ achievement tables
-- Run this once against the existing gameswaphq-users D1 database.

CREATE TABLE IF NOT EXISTS game_play_sessions (
    id TEXT PRIMARY KEY,
    user_id INTEGER NOT NULL,
    game_id TEXT NOT NULL,
    started_at INTEGER NOT NULL,
    completed_at INTEGER,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_game_play_sessions_user_completed
ON game_play_sessions(user_id, completed_at);

CREATE TABLE IF NOT EXISTS approved_games (
    game_id TEXT PRIMARY KEY,
    user_id INTEGER NOT NULL,
    approved_at INTEGER NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_approved_games_user
ON approved_games(user_id);

CREATE TABLE IF NOT EXISTS user_achievements (
    user_id INTEGER NOT NULL,
    achievement_id TEXT NOT NULL,
    earned_at INTEGER NOT NULL,
    PRIMARY KEY (user_id, achievement_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
