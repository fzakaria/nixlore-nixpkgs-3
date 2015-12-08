From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] tpm thePenguinPachine: use pillow instead of pil
Date: Tue, 08 Dec 2015 14:17:05 +0000
Message-ID: <11553.patch.8d18e4c9f838@nixpkgs.nixlore.dev>
In-Reply-To: <11553@nixpkgs.nixlore.dev>
References: <11553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11553/commits/8d18e4c9f8387ee65ed85af3db59ff0dec513225
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was already broken, and still is.
---
 pkgs/games/thePenguinMachine/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix          | 4 +++-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/thePenguinMachine/default.nix b/pkgs/games/thePenguinMachine/default.nix
index 479004a9af4d..934b712fe121 100644
--- a/pkgs/games/thePenguinMachine/default.nix
+++ b/pkgs/games/thePenguinMachine/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, python, pil, pygame, SDL} @ args: with args;
+{stdenv, fetchurl, python, pillow, pygame, SDL} @ args: with args;
 stdenv.mkDerivation {
   name = "thePenguinMachine";
 
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
 
   broken = true; # Not found
 
-  buildInputs = [python pil pygame SDL];
+  buildInputs = [python pillow pygame SDL];
 
   configurePhase = ''
 		sed -e "/includes = /aincludes.append('${SDL}/include/SDL')" -i setup.py;
@@ -32,9 +32,9 @@ stdenv.mkDerivation {
 		cp -r .  "$out"/share/tpm/build-dir
 		mkdir -p "$out/bin"
 		echo "#! /bin/sh" >> "$out/bin/tpm"
-		echo "export PYTHONPATH=\"\$PYTHONPATH:$PYTHONPATH:$(echo ${pil}/lib/python*/site-packages/PIL)\"" >> "$out/bin/tpm"
+		echo "export PYTHONPATH=\"\$PYTHONPATH:$PYTHONPATH:$(echo ${pillow}/lib/python*/site-packages/PIL)\"" >> "$out/bin/tpm"
 		echo "cd \"$out/share/tpm/build-dir\"" >> "$out/bin/tpm"
-		echo "export PYTHONPATH=\"\$PYTHONPATH:$PYTHONPATH:$(echo ${pil}/lib/python*/site-packages/PIL)\"" >> "$out/bin/tpm"
+		echo "export PYTHONPATH=\"\$PYTHONPATH:$PYTHONPATH:$(echo ${pillow}/lib/python*/site-packages/PIL)\"" >> "$out/bin/tpm"
 		echo "${python}/bin/python \"$out\"/share/tpm/build-dir/ThePenguinMachine.py \"\$@\"" >> "$out/bin/tpm"
 		chmod a+x "$out/bin/tpm"
 		'';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccf0241cee55..dd2f0130e886 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14223,7 +14223,9 @@ let
 
   tome4 = callPackage ../games/tome4 { };
 
-  tpm = callPackage ../games/thePenguinMachine { };
+  tpm = callPackage ../games/thePenguinMachine {
+    inherit (pythonPackages) pillow;
+  };
 
   trackballs = callPackage ../games/trackballs {
     debug = false;
