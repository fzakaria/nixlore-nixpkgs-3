From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/plotinus: fix non-deterministic failures
Date: Wed, 09 May 2018 19:04:21 +0000
Message-ID: <40239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40239
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The test [failed sometimes on Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.plotinus.x86_64-linux), likely because a window didn't get focus before typing into it.

Use `xdotool` to make sure the right window has focus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40239
base-commit: 3befef82793490ff6ad33e5cdf026fbbbfef864e
