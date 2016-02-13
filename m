From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix fceux
Date: Sat, 13 Feb 2016 16:01:33 +0000
Message-ID: <12971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12971
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fceux package seems to be broken; this fixes it.

fceux needs lua 5.1; 5.2 seems to have introduced breaking API changes.

I removed the SYSTEM_LUA argument because we do want to build with the
system-provided lua, not the lua bundled in the fceux tarball.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12971
base-commit: e63a3a6ad4a1a3fe7d5b7a2d07fd6ef8f8563bac
