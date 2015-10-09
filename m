From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-tarball.nix: Fail if nixpkgs doesn't evaluate without warnings
Date: Fri, 09 Oct 2015 21:29:19 +0000
Message-ID: <10297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10297
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 3d6110d2217f40225debc2f1902b0f22142e6f66 added a well-meaning
warning message, which unfortunately would also show up each time
`nix-env -qa` was run. It has been since fixed, but let's add a check
to prevent such errors from reaching the nixpkgs channel in the future.

Tested by reverting e6eb42912856beba737b3225a3c7f41068a173ca on top of this,
and observed that `nix-build pkgs/top-level/release.nix  -A tarball` fails as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10297
base-commit: e8ca6b7a62428107d15810981efdef7cbe77c703
