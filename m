From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing autoreconf phase in i3 derivation ?
Date: Sun, 06 Aug 2017 17:13:14 +0000
Message-ID: <27986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27986
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've written an overlay to install the window manager i3 from a local repository (see below for the overlay). i3 won't build because there is no ./configure script. My guess is that because autoreconf is not run (but I don't understand why without my overlay it would work).

### Steps to reproduce
1. Clone i3 with in `git clone git@github.com:i3/i3.git ~/i3 `

2. Then create ~/.config/nixpkgs/overlays/i3.nix
```
self: super:
{
  i3dev = super.i3.overrideAttrs (oldAttrs: {
	  name = "toto"; 
          src = ~/i3;
	});
}
```
3. try to install/build it
`nix-env -vvv -f ~/nixpkgs  -iK toto` ( ~/nixpkgs is a clone of this repository)
Which produces:
```
|   |   |   found build user ‘nixbld8’
|   |   |   found build user ‘nixbld9’
|   |   |   trying user ‘nixbld1’
|   |   |   killing all processes running under uid ‘30001’
|   |   |   executing builder ‘/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/bash’
unpacking sources
unpacking source archive /nix/store/nga71s15l7351fc26h10fwh2b3dbv5i2-i3
source root is i3
patching sources
patching script interpreter paths in .
./travis/docker-build-and-push.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./travis/check-safe-wrappers.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./travis/run-tests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./travis/debian-build.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./travis/check-spelling.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./travis/docs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./travis/skip-pkg.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./travis/check-formatting.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./travis/cleanup-bintray.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./travis/prep-bintray.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./travis/deploy-github-pages.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./travis/clang-analyze.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./travis/ha.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./i3-sensible-terminal: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./i3-sensible-editor: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./i3-migrate-config-to-v4: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./i3-input/convmap.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./i3-save-tree: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./testcases/complete-run.pl.in: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./testcases/new-test: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./testcases/Makefile.PL: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./i3-dmenu-desktop: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./contrib/gtk-tree-watch.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./contrib/dump-asy.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./contrib/i3-wsbar: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./contrib/trivial-bar-script.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./debian/rules: interpreter directive changed from "/usr/bin/make -f" to "/nix/store/lrrq4f2dhir5f12disgkkrmff7l5i3jd-gnumake-4.2.1/bin/make -f"
./generate-command-parser.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
./i3-sensible-pager: interpreter directive changed from "/bin/sh" to "/nix/store/y6mfysf2w7yx30bfyp9qk9br29qccwlw-bash-4.4-p12/bin/sh"
./docs/i3-pod2html: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/9q6j66q3ga7q6r89n33bxjh7p6nii76s-perl-5.24.1/bin/perl"
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
glibPreInstallPhase
installing
install flags: install           pkgconfigdir=/nix/store/na4s3r3171c9j7m1w7lfc3pld4fxw3iw-toto/lib/pkgconfig         m4datadir=/nix/store/na4s3r3171c9j7m1w7lfc3pld4fxw3iw-toto/share/aclocal aclocaldir=/nix/store/na4s3r3171c9j7m1w7lfc3pld4fxw3iw-toto/share/aclocal          gsettingsschemadir=/nix/store/na4s3r3171c9j7m1w7lfc3pld4fxw3iw-toto/share/gsettings-schemas/toto/glib-2.0/schemas/
make: *** No rule to make target 'install'.  Stop.
|   |   building of ‘/nix/store/cm8y1wphnachixfsqqkr5rhla32ggv1q-toto.drv’: got EOF
|   |   building of ‘/nix/store/cm8y1wphnachixfsqqkr5rhla32ggv1q-toto.drv’: woken up
|   |   building of ‘/nix/store/cm8y1wphnachixfsqqkr5rhla32ggv1q-toto.drv’: build done
|   |   builder process for ‘/nix/store/cm8y1wphnachixfsqqkr5rhla32ggv1q-toto.drv’ finished
|   |   killing all processes running under uid ‘30001’
|   |   note: keeping build directory ‘/tmp/nix-build-toto.drv-3’
|   |   builder for ‘/nix/store/cm8y1wphnachixfsqqkr5rhla32ggv1q-toto.drv’ failed with exit code 2
|   |   lock released on ‘/nix/store/gfik55700nx6hl32gp7z8wklyf9lq0dz-toto-debug.lock’
|   |   lock released on ‘/nix/store/na4s3r3171c9j7m1w7lfc3pld4fxw3iw-toto.lock’
|   |   building of ‘/nix/store/cm8y1wphnachixfsqqkr5rhla32ggv1q-toto.drv’: done
|   building of ‘/nix/store/cm8y1wphnachixfsqqkr5rhla32ggv1q-toto.drv’: goal destroyed
error: build of ‘/nix/store/cm8y1wphnachixfsqqkr5rhla32ggv1q-toto.drv’ failed

```
Even though I've close to 0 experience with writing nix expressions, I tried the following
```
diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index df7ba69..f83ae86 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, which, pkgconfig, makeWrapper, libxcb, xcbutilkeysyms
+{ autoreconfHook, fetchurl, stdenv, which, pkgconfig, makeWrapper, libxcb, xcbutilkeysyms
 , xcbutil, xcbutilwm, xcbutilxrm, libstartup_notification, libX11, pcre, libev
 , yajl, xcb-util-cursor, coreutils, perl, pango, perlPackages, libxkbcommon
 , xorgserver, xvfb_run }:
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "12ngz32swh9n85xy0cz1lq16aqi9ys5hq19v589q9a97wn1k3hcl";
   };
 
-  nativeBuildInputs = [ which pkgconfig makeWrapper ];
+  nativeBuildInputs = [ autoreconfHook which pkgconfig makeWrapper ];
```
This works better until it fails here I dunno why.
```

   CC       src/i3-ewmh.o
  CC       src/i3-fake_outputs.o
  CC       src/i3-floating.o
  CC       src/i3-handlers.o
  CC       src/i3-ipc.o
In file included from src/ipc.c:12:0:
src/ipc.c: In function 'handle_get_version':
./../i3/include/yajl_utils.h:19:50: error: expected expression before ')' token
 #define y(x, ...) yajl_gen_##x(gen, ##__VA_ARGS__)
                                                  ^
src/ipc.c:908:5: note: in expansion of macro 'y'
     y(integer, MAJOR_VERSION);
     ^
./../i3/include/yajl_utils.h:19:50: error: expected expression before ')' token
 #define y(x, ...) yajl_gen_##x(gen, ##__VA_ARGS__)
                                                  ^
src/ipc.c:911:5: note: in expansion of macro 'y'
     y(integer, MINOR_VERSION);
     ^
make[1]: *** [Makefile:2272: src/i3-ipc.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-toto.drv-2/i3'
```
## Technical details

* System: (NixOS: `nixos-version`): 17.03.1596.8d9c8383f9 (Gorilla)

* Nix version: (run `nix-env --version`): nix-env (Nix) 1.11.11
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 17.03.1596.8d9c8383f9
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`) false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27986
