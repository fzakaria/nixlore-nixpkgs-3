From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mozc do not build on nixos-unstable
Date: Tue, 15 Aug 2017 15:38:05 +0000
Message-ID: <28299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28299
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Both `fcitx-mozc` and `ibus-mozc` do not build on nixos-unstable
After bisecting, I got:
```
$ git bisect visualize --oneline 
0ff782e141 (refs/bisect/bad) makeWrapper: fix regression introduced in #24944
7a6d4f4710 (refs/bisect/skip-7a6d4f47105379ab2638779aa30250de9e132023) Merge remote-tracking branch 'upstream/master' into HEAD
c00a95be63 (refs/bisect/skip-c00a95be6324dffe0afe96f2a362f4c8a2d2364e) nix-prefetch-git: fix wrapProgram call
67f37b70e8 (refs/bisect/skip-67f37b70e8eaae8372c05519c43d5a0557ee037b) Merge pull request #24944 from ahmedtd/make-makewrapper-picky
a6e7dffd1f (refs/bisect/skip-a6e7dffd1f8e60e852c3de4bf9b153ba874d2823) cc-wrapper: Fix standalone ld
c8e9dcc8a4 (refs/bisect/skip-c8e9dcc8a44e95fc7aab436587049b5c95e4e86a) cc-wrapper: Fix standalone gcc
c8f7f18e69 (refs/bisect/skip-c8f7f18e69c01907f52634bb6b926a99b030cb95) cc-wrapper: Fix adding directories to rpath
e1d46c0c4d (HEAD, refs/bisect/skip-e1d46c0c4d3bdb0aa42a04bc2bfcadc641b4ac05) makeWrapper: Only wrap normal executable files
3e981b9e33 (refs/bisect/skip-3e981b9e33141ec8bafd8ecf36cde9cbafaac180) Revert "cc-wrapper: fix set -u errors"
67a41eafe9 (refs/bisect/skip-67a41eafe9c92269c9f6788f5f54a4b0d282cb96) cc-wrapper: fix set -u errors
89af5d93e6 (refs/bisect/skip-89af5d93e63a35851f2f980c72ab61b2fc6110f0) Merge remote-tracking branch 'upstream/master' into HEAD
b196230e71 (refs/bisect/skip-b196230e711717a388fd0995d5ec4c84d25b002d) Merge pull request #25185 from ahmedtd/fix-makewrapper-unsupported-args
ece5387b09 (refs/bisect/skip-ece5387b09704be1335c9c32279507a76fcf23c1) makeWrapper: Die on unsupported arguments
12354b8eb5 (refs/bisect/skip-12354b8eb55fd76db73df6efab82aa083c7cfae4) dieHook: Add `die` utility function
810fb0c968 (refs/bisect/skip-810fb0c9682053dcaa3eadfff4f52128f9cb5c4f) cc-wrapper: Don't slurp `NIX_DONT_SET_RPATH` twice
1271e5e0d4 (refs/bisect/skip-1271e5e0d49678ab7fa560647e547004a4f87e31) Merge remote-tracking branch 'upstream/master' into HEAD
b949f30858 (refs/bisect/skip-b949f30858725922c51629d53e798ef206fd4834) Merge pull request #27672 from obsidiansystems/cc-wrapper-elegant
2493454e13 (refs/bisect/skip-2493454e13c25ff990d06deb38b1024e4a0a99f8) cc-wrapper: Use `set -u` throughout
a8bd415fa0 (refs/bisect/skip-a8bd415fa06a100b29297db86aadb6f00da70bbf) unzip: cc-wrapper has been fixed so don't need to be so clever
42f35503b5 (refs/bisect/skip-42f35503b56e293759685e9fb2a66ba75a55c339) cc-wrapper: Make hygienic
9f1e009975 (refs/bisect/skip-9f1e009975dc2d58541de435c74a26afe011542a) cc-wrapper: Unconditionally use @infixSalt@ accross the board
5ba3972add (refs/bisect/skip-5ba3972addac3dd56518da294d088c92a6fb9798) cc-wrapper: Stop preWrapping
```
(I skipped those commit because mozc's dependencies failed to build or takes to long to build, so I cannot test whether mozc builds or not)

mozc build error message:
```
clang++ -MMD -MF obj/base/string_piece.string_piece.o.d -DOS_LINUX -DMOZC_BUILD -DCHANNEL_DEV -DENABLE_GTK_RENDERER -DNDEBUG -DQT_NO_DEBUG -DNO_LOGGING -DIGNORE_HELP_FLAG -DIGNORE_INVALID_FLAG -I/tmp/nix-build-ibus-mozc-2.20.2673.102.drv-0/mozc-280e38fe3d9db4df52f0713acf2ca65898cd697a-src/src -Igen -Wall -Wno-char-subscripts -Wno-sign-compare -Wno-deprecated-declarations -Wwrite-strings -fPIC -fno-exceptions -fmessage-length=0 -fno-strict-aliasing -funsigned-char -include base/namespace.h -pipe -pthread -fno-omit-frame-pointer -fstack-protector --param=ssp-buffer-size=4 -Wtype-limits -O2 -Wno-deprecated -Wno-covered-switch-default -Wno-unnamed-type-template-args -Wno-c++11-narrowing -std=gnu++0x -std=gnu++0x  -c ../../base/string_piece.cc -o obj/base/string_piece.string_piece.o
In file included from ../../base/string_piece.cc:30:
/tmp/nix-build-ibus-mozc-2.20.2673.102.drv-0/mozc-280e38fe3d9db4df52f0713acf2ca65898cd697a-src/src/base/string_piece.h:35:10: fatal error: 'cstddef' file not found
#include <cstddef>
         ^~~~~~~~~
1 error generated.
```
It seems that `clang` is unable to find `<cstddef>`, maybe something related to `clangStdenv` is borken?

### Steps to reproduce
Type `nix-env -i ibus-mozc` or `nix-env -i fcitx-mozc`. ( `059d722e5c` )

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.09pre111447.a7c8f5e419 (Hummingbird)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.13
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.09pre112893.059d722e5c"
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28299
