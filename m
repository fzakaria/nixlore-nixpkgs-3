From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: make added libs optional
Date: Sat, 23 Jun 2018 01:54:45 +0000
Message-ID: <42411.patch.80bfccdd2828@nixpkgs.nixlore.dev>
In-Reply-To: <42411@nixpkgs.nixlore.dev>
References: <42411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42411/commits/80bfccdd2828d7087779f323d31a28ec1408acf0
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some linker configurtions have issues when you give it a library that
it’s not expecting. This seems to happen most often in cross
compilation for some reason. We now add a global option to disable
this behavior:

  $dontAddLibs

When set to non-empty, this will prevent Nix setup hooks from adding
"compatibility" libraries. Because certain libc’s will not need these
compatiblity libraries, we have two other variables that control
adding libintl & libiconv.

  $dontAddLibiconv
  $dontAddLibintl

These will be set when compiling with Glibc & Musl which already have
their own version bundled. You can also set them manually in your
derivation to disable the behavior.
---
 pkgs/development/libraries/gettext/default.nix        |  2 +-
 .../libraries/gettext/gettext-setup-hook.sh           |  2 +-
 pkgs/development/libraries/libiconv/default.nix       |  2 ++
 pkgs/development/libraries/libiconv/setup-hook.sh     |  6 ++++--
 pkgs/os-specific/bsd/netbsd/compat-setup-hook.sh      | 11 +++++++----
 pkgs/os-specific/bsd/netbsd/fts-setup-hook.sh         |  7 +++++--
 6 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 07db27dcc791..54d66e75dfc5 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     ../../../build-support/setup-hooks/role.bash
     ./gettext-setup-hook.sh
   ];
-  gettextNeedsLdflags = hostPlatform.libc != "glibc" && !hostPlatform.isMusl;
+  dontAddLibintl = hostPlatform.libc == "glibc" || hostPlatform.isMusl;
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/gettext/gettext-setup-hook.sh b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
index 0a6bc0dd253a..5d229e292c13 100644
--- a/pkgs/development/libraries/gettext/gettext-setup-hook.sh
+++ b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
@@ -10,7 +10,7 @@ addEnvHooks "$hostOffset" gettextDataDirsHook
 
 # libintl must be listed in load flags on non-Glibc
 # it doesn't hurt to have it in Glibc either though
-if [ ! -z "@gettextNeedsLdflags@" ]; then
+if [ -z "$dontAddLibintl" ] && [ -z "$dontAddLibs" ]; then
     # See pkgs/build-support/setup-hooks/role.bash
     getHostRole
     export NIX_${role_pre}LDFLAGS+=" -lintl"
diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index 169a4d38bb53..13eacee76f30 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     ./setup-hook.sh
   ];
 
+  dontAddLibintl = hostPlatform.libc == "glibc" || hostPlatform.libc == "musl";
+
   postPatch =
     lib.optionalString ((hostPlatform != buildPlatform && hostPlatform.libc == "msvcrt") || stdenv.cc.nativeLibc)
       ''
diff --git a/pkgs/development/libraries/libiconv/setup-hook.sh b/pkgs/development/libraries/libiconv/setup-hook.sh
index d20e94513e26..0036dd0995db 100644
--- a/pkgs/development/libraries/libiconv/setup-hook.sh
+++ b/pkgs/development/libraries/libiconv/setup-hook.sh
@@ -2,5 +2,7 @@
 # it doesn't hurt to have it in Glibc either though
 
 # See pkgs/build-support/setup-hooks/role.bash
-getHostRole
-export NIX_${role_pre}LDFLAGS+=" -liconv"
+if [ -z "$dontAddLibiconv" ] && [ -z "$dontAddLibs" ]; then
+    getHostRole
+    export NIX_${role_pre}LDFLAGS+=" -liconv"
+fi
diff --git a/pkgs/os-specific/bsd/netbsd/compat-setup-hook.sh b/pkgs/os-specific/bsd/netbsd/compat-setup-hook.sh
index 81df09eba176..363ed34287cf 100644
--- a/pkgs/os-specific/bsd/netbsd/compat-setup-hook.sh
+++ b/pkgs/os-specific/bsd/netbsd/compat-setup-hook.sh
@@ -1,6 +1,9 @@
 # See pkgs/build-support/setup-hooks/role.bash
-getHostRole
 
-export NIX_${role_pre}LDFLAGS+=" -lnbcompat"
-export NIX_${role_pre}CFLAGS_COMPILE+=" -DHAVE_NBTOOL_CONFIG_H"
-export NIX_${role_pre}CFLAGS_COMPILE+=" -include nbtool_config.h"
+if ! [ -z "$dontAddLibs" ]; then
+    getHostRole
+
+    export NIX_${role_pre}LDFLAGS+=" -lnbcompat"
+    export NIX_${role_pre}CFLAGS_COMPILE+=" -DHAVE_NBTOOL_CONFIG_H"
+    export NIX_${role_pre}CFLAGS_COMPILE+=" -include nbtool_config.h"
+fi
diff --git a/pkgs/os-specific/bsd/netbsd/fts-setup-hook.sh b/pkgs/os-specific/bsd/netbsd/fts-setup-hook.sh
index 5cf8c753aec3..b9ae013cc20c 100644
--- a/pkgs/os-specific/bsd/netbsd/fts-setup-hook.sh
+++ b/pkgs/os-specific/bsd/netbsd/fts-setup-hook.sh
@@ -1,4 +1,7 @@
 # See pkgs/build-support/setup-hooks/role.bash
-getHostRole
 
-export NIX_${role_pre}LDFLAGS+=" -lfts"
+if ! [ -z "$dontAddLibs" ]; then
+    getHostRole
+
+    export NIX_${role_pre}LDFLAGS+=" -lfts"
+fi
