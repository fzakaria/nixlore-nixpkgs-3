From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bridge-utils: drop
Date: Tue, 15 Dec 2026 00:39:44 +0000
Message-ID: <602587.patch.14f9498fa534@nixpkgs.nixlore.dev>
In-Reply-To: <602587@nixpkgs.nixlore.dev>
References: <602587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602587/commits/14f9498fa53468091a3302d079dc0941f20a82f9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215003944.Y3QAmTDyPxTjcJxOb2zvRQboei7UQj4v5pBVn3cVOKU@z>

The deprecated brctl command has been superseded by ip and bridge
from iproute2.
---
 .../manual/release-notes/rl-2705.section.md   |  3 ++
 .../by-name/br/bridge-utils/autoconf-ar.patch | 21 ---------
 pkgs/by-name/br/bridge-utils/package.nix      | 47 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 4 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/br/bridge-utils/autoconf-ar.patch
 delete mode 100644 pkgs/by-name/br/bridge-utils/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..007b6522bfe4 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -24,6 +24,9 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
+- `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
+  For example, use `ip link add name br0 type bridge` instead of `brctl addbr br0`.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
diff --git a/pkgs/by-name/br/bridge-utils/autoconf-ar.patch b/pkgs/by-name/br/bridge-utils/autoconf-ar.patch
deleted file mode 100644
index 21b089179ce1..000000000000
--- a/pkgs/by-name/br/bridge-utils/autoconf-ar.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/configure.ac
-+++ b/configure.ac
-@@ -9,6 +9,7 @@ dnl Checks for programs.
- AC_PROG_CC
- AC_PROG_INSTALL
- AC_PROG_RANLIB
-+AC_CHECK_TOOL([AR], [ar])
- 
- dnl Checks for header files.
- AC_HEADER_STDC
---- a/libbridge/Makefile.in
-+++ b/libbridge/Makefile.in
-@@ -1,7 +1,7 @@
- 
- KERNEL_HEADERS=-I@KERNEL_HEADERS@
- 
--AR=ar
-+AR=@AR@
- RANLIB=@RANLIB@
- 
- CC=@CC@
diff --git a/pkgs/by-name/br/bridge-utils/package.nix b/pkgs/by-name/br/bridge-utils/package.nix
deleted file mode 100644
index 20ce02cd73d6..000000000000
--- a/pkgs/by-name/br/bridge-utils/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bridge-utils";
-  version = "1.7.1";
-
-  src = fetchurl {
-    url = "https://kernel.org/pub/linux/utils/net/bridge-utils/bridge-utils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ph2L5PGhQFxgyO841UTwwYwFszubB+W0sxAzU2Fl5g4=";
-  };
-
-  patches = [
-    ./autoconf-ar.patch
-
-    (fetchpatch {
-      name = "musl-includes.patch";
-      url = "https://git.alpinelinux.org/aports/plain/main/bridge-utils/fix-PATH_MAX-on-ppc64le.patch?id=12c9046eee3a0a35665dc4e280c1f5ae2af5845d";
-      sha256 = "sha256-uY1tgJhcm1DFctg9scmC8e+mgowgz4f/oF0+k+x+jqw=";
-    })
-  ];
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  strictDeps = true;
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Userspace tool to configure linux bridges (deprecated in favour or iproute2)";
-    mainProgram = "brctl";
-    homepage = "https://wiki.linuxfoundation.org/networking/bridge";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.booxter ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8233f442cccc..bfc616f2fd8f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -477,6 +477,7 @@ mapAliases {
   breads-ad = throw "'breads-ad' has been removed because its source is no longer available"; # Added 2025-12-20
   break-time = throw "'break-time' has been removed because it is not maintained upstream and has insecure dependencies."; # Added 2025-12-01
   breath-theme = throw "'breath-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
+  bridge-utils = throw "'bridge-utils' has been removed because 'brctl' is deprecated. Use 'ip' and 'bridge' from 'iproute2' instead."; # Added 2026-12-14
   brise = throw "'brise' has been removed. Use 'rime-data' instead."; # Added 2026-09-04
   brogue = warnAlias "Use 'brogue-ce' instead of 'brogue' for updated releases" brogue-ce; # Added 2025-10-04
   btanks = throw "'btanks' has been removed as it's been unmaintained since 2010 and fails to build"; # Added 2025-11-29
