From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ld: -rpath can only be used when targeting Mac OS X 10.5 or later
Date: Sat, 19 May 2018 20:05:12 +0000
Message-ID: <40787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40787
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Is there an easy way to disable rpath in ld-wrapper.sh? Right now it looks like it will add an -rpath arg every time.

This happens when -mmacosx-version-min is set really low. We can always of course patch it, but it might be nice to support these really old macosx versions.

The original culprit is NIX_COREFOUNDATION_RPATH being set here:

https://github.com/NixOS/nixpkgs/blob/136403655c15b830fff4f58fd90b3e1478c7ba30/pkgs/stdenv/darwin/default.nix#L341

Here is the source code causing this issue:

https://github.com/libretro/libretro-fceumm/blob/master/Makefile.libretro#L88

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40787
