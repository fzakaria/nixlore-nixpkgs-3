From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] treewide: update code that explicitly disables pre/post hooks
Date: Tue, 20 Oct 2026 10:27:34 +0000
Message-ID: <576327.patch.8516c2770654@nixpkgs.nixlore.dev>
In-Reply-To: <576327@nixpkgs.nixlore.dev>
References: <576327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576327/commits/8516c2770654c538bddee96b3d1bc6d01f620f95
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix                    | 1 +
 pkgs/build-support/fetchurl/builder.sh                         | 1 +
 .../development/interpreters/python/hooks/conda-unpack-hook.sh | 2 +-
 pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh  | 2 +-
 .../development/interpreters/python/hooks/wheel-unpack-hook.sh | 2 +-
 pkgs/development/python-modules/granian/default.nix            | 3 ++-
 6 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 7d1c24674d09..9f3c9f0712d9 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -37,6 +37,7 @@ let
             mkdir $out
             cp sysdeps/generic/unsecvars.h $out
           '';
+          postInstall = "";
         }
       );
     };
diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 9a5a8e2f7987..e1e9772cfb8c 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -85,6 +85,7 @@ finish() {
     if [ -z "$skipPostFetch" ]; then
         runHook postFetch
     fi
+    runHookDone[postFetch]=1
 
     exit 0
 }
diff --git a/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
index b9d13fe1ee10..f90ccc1d42bc 100644
--- a/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
@@ -8,7 +8,7 @@ condaUnpackPhase() {
     # use lbzip2 for parallel decompression (bz2 is slow)
     lbzip2 -dc -n $NIX_BUILD_CORES $src | tar --exclude='info' -x
 
-    # runHook postUnpack # Calls find...?
+    runHookDone[postUnpack]=1 # Calls find...?
     echo "Finished executing condaUnpackPhase"
 }
 
diff --git a/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
index 25d099bfc5ef..8fb33194b6ca 100644
--- a/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
@@ -7,7 +7,7 @@ eggUnpackPhase() {
 
     cp "$src" "$(stripHash "$src")"
 
-    # runHook postUnpack # Calls find...?
+    runHookDone[postUnpack]=1 # Calls find...?
     echo "Finished executing eggUnpackPhase"
 }
 
diff --git a/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
index d15ec0412c25..4b81cb3b6eb9 100644
--- a/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
@@ -8,7 +8,7 @@ wheelUnpackPhase() {
     mkdir -p dist
     cp "$src" "dist/$(stripHash "$src")"
 
-    # runHook postUnpack # Calls find...?
+    runHookDone[postUnpack]=1 # Calls find...?
     echo "Finished executing wheelUnpackPhase"
 }
 
diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 7a921182d27d..b968ccdfad4c 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -112,9 +112,10 @@ buildPythonPackage rec {
     # overridePythonAttrs is not available in finalAttrs.finalPackage
     pytest = granian.overridePythonAttrs {
       pname = "granian-with-check-phase";
+
+      preBuild = "";
       # skip repeat build
       buildPhase = ''
-        # runHook preBuild
         die() { echo >&2 "$@"; exit 1; }
         [[ ! -d dist ]] || die "ERROR: dist/ found at start of buildPhase"
         cp -r ${granian.dist} dist
