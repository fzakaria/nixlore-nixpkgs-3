From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix sudo installation issue #3027
Date: Sun, 22 Jun 2014 17:54:08 +0000
Message-ID: <3055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3055
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIMEDIR is no longer used to refer to the timestamp state dir. This patch configures `rundir` / `vardir` instead.

Resolves Issue #3027.

Also use configure flags where possible rather than patching pathnames.h so that we'll get better errors if those items change in the future.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3055
base-commit: 2eea864503cf26957e8c4c0b0471783fc139458e
