From: "Xander Remon van der Goot" <xandervandergoot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Idris: fix "addEnvHooks: command not found" (#33820)
Date: Sat, 13 Jan 2018 22:01:55 +0000
Message-ID: <33838.patch.f87aab887563@nixpkgs.nixlore.dev>
In-Reply-To: <33838@nixpkgs.nixlore.dev>
References: <33838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33838/commits/f87aab8875632cc5e1aa497a91d26d6da855dd9e
X-GitHub-Login: xrvdg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the current head 'addEnvHooks' doesn't seem to be available in 'preHook'.
This patch tries to stay as close as the original by moving the code to
'setupHook'.
---
 .../idris-modules/build-idris-package.nix     | 42 ++++++++++---------
 1 file changed, 22 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
index 66eddd0e3602..ba0eccd94dad 100644
--- a/pkgs/development/idris-modules/build-idris-package.nix
+++ b/pkgs/development/idris-modules/build-idris-package.nix
@@ -2,26 +2,27 @@
 #
 # args: Additional arguments to pass to mkDerivation. Generally should include at least
 #       name and src.
-{ stdenv, idris, gmp }: args: stdenv.mkDerivation ({
-  preHook = ''
-    # Library import path
-    export IDRIS_LIBRARY_PATH=$PWD/idris-libs
-    mkdir -p $IDRIS_LIBRARY_PATH
-
-    # Library install path
-    export IBCSUBDIR=$out/lib/${idris.name}
-    mkdir -p $IBCSUBDIR
-
-    addIdrisLibs () {
-      if [ -d $1/lib/${idris.name} ]; then
-        ln -sv $1/lib/${idris.name}/* $IDRIS_LIBRARY_PATH
-      fi
-    }
-
-    # All run-time deps
-    addEnvHooks 0 addIdrisLibs
-  '';
-
+{ stdenv, writeScript, makeSetupHook, idris, gmp }: args:
+let setupfile = writeScript "setupfile" ''
+  export IDRIS_LIBRARY_PATH=$PWD/idris-libs
+  mkdir -p $IDRIS_LIBRARY_PATH
+
+  # Library install path
+  export IBCSUBDIR=$out/lib/${idris.name}
+  mkdir -p $IBCSUBDIR
+
+  addIdrisLibs () {
+  if [ -d $1/lib/${idris.name} ]; then
+  ln -svf $1/lib/${idris.name}/* $IDRIS_LIBRARY_PATH
+  fi
+  }
+
+  # All run-time deps
+  addEnvHooks "$targetOffset" addIdrisLibs
+'';
+in
+stdenv.mkDerivation ({
+  setupHook = setupfile;
   buildPhase = ''
     ${idris}/bin/idris --build *.ipkg
   '';
@@ -35,6 +36,7 @@
   '';
 
   installPhase = ''
+    export IBCSUBDIR=$out/lib/${idris.name}
     ${idris}/bin/idris --install *.ipkg --ibcsubdir $IBCSUBDIR
   '';
 
