From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: mysqlBackup / postgresqlBackup filename patterns
Date: Tue, 23 Jun 2026 18:06:47 +0000
Message-ID: <27267.c4782090878@nixpkgs.nixlore.dev>
In-Reply-To: <27267@nixpkgs.nixlore.dev>
References: <27267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27267#issuecomment-4782090878
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The modules took a different route than the proposed `pattern`. `postgresqlBackup` now writes atomically and keeps current + one previous (`db.sql.gz` → `db.prev.sql.gz`, via an `.in-progress` rename), and `mysqlBackup` does the atomic `.tmp` → rename — covering the real goal (a failed/overwriting dump can't destroy a good backup) without amassing files needing cleanup, which the RFC itself flagged.

For deep timestamped history/retention, the dedicated `services.restic.backups` / `services.borgbackup` modules pointed at the backup `location` are the intended path (proper `--keep-daily` pruning). Suggest closing as won't-implement.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
