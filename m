From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add Handbrake 0.9.9 and break out its patches
Date: Sat, 03 May 2014 13:42:50 +0000
Message-ID: <2482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2482
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds handbrake 0.9.9.

Handbrake has the habit of downloading all it dependencies and compiling them itself, with patches. That has been patched out, and the relevant patches were applied to existing packages (and sent upstream where possible). Furthermore, the non-free library faac has been spliced off so it is only added when you allowUnfree.

The patches seem like they shouldn't interfere with other packages using the same libraries but I didn't test that. This compiles cleanly on 14.04 and it's still compiling vs master so I thought I'd send in the pull request for comments :smile:.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2482
base-commit: 849f6788acd5abc5cde63e02f1129ad8aa16bd05
