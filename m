From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/44] Adds `doVerbose` to the generic haskell builder
Date: Sat, 17 Mar 2018 15:41:47 +0000
Message-ID: <37254.patch.8b8a23837deb@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/8b8a23837debb3ed7438548c8a2708b1eff598da
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 7ffa21d60ed1..f88b55e0ac9b 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -22,6 +22,7 @@ in
 , description ? ""
 , doCheck ? !isCross && (stdenv.lib.versionOlder "7.4" ghc.version)
 , doBenchmark ? false
+, doVerbose ? false
 , doHoogle ? true
 , editedCabalFile ? null
 , enableLibraryProfiling ? true
@@ -339,7 +340,7 @@ stdenv.mkDerivation ({
 
   buildPhase = ''
     runHook preBuild
-    ${setupCommand} build ${buildTarget}${crossCabalFlagsString}
+    ${setupCommand} build ${buildTarget}${crossCabalFlagsString}${optionalString doVerbose " -v3"}
     runHook postBuild
   '';
 
