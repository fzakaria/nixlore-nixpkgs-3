From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/mysqlbackup: fix non-deterministic failure
Date: Wed, 09 May 2018 22:20:08 +0000
Message-ID: <40258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40258
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Test sometimes [failed on Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.mysqlBackup.x86_64-linux) as it looked for a backup file that was not yet created.

Fixed by  waiting for backup to finish and backup file to appear.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40258
base-commit: 19ac1d7fd62b500326c2a1bad15b9e2fd7cb082c
