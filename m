From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] stdenv: Don't put man pages into `doc` outputs
Date: Sun, 16 Jul 2017 14:32:53 +0000
Message-ID: <27424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27424
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes make stdenv no longer put manpages into the `doc` output, as that output is not installed into user environments by default. Also GNU info pages aren't put into the `man` output anymore because if `programs.man.enable = false`, the `man` outputs won't be installed and such info pages would again disappear.

Affected packages have been compile tested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27424
base-commit: 486e1c3c16b922818c182de37c9f21a6c2d5309a
