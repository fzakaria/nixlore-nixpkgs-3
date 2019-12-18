From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] WIP: Fix hie-bios test suite
Date: Wed, 18 Dec 2019 13:10:30 +0000
Message-ID: <75869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75869
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I tried to fix the `hie-bios` test suite, see https://github.com/mpickering/hie-bios/issues/107. It needs the `stack` and `cabal` executables in path. But they need to access directories `~/.stack` and `~/.cabal`, so I guess we need to `mkdir` them before the `checkPhase`? I'm not sure where to do that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75869
base-commit: 0b626654adb3c24067846012c58651587e551df1
