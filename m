From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: enable strictDeps by default
Date: Sat, 18 Apr 2026 20:45:10 +0000
Message-ID: <511230.patch.492a6e622824@nixpkgs.nixlore.dev>
In-Reply-To: <511230@nixpkgs.nixlore.dev>
References: <511230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511230/commits/492a6e62282491f08a3999ff54fa61037986b18f
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260418204510.7i5AkiIlvZAqV4ymIEdw89Yk-JUXaaHWbEWjz4N6e60@z>

---
 pkgs/development/haskell-modules/configuration-nix.nix | 1 +
 pkgs/development/haskell-modules/generic-builder.nix   | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 2c0fc2f53f05..9a210db3eb1e 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1299,6 +1299,7 @@ builtins.intersectAttrs super {
     in
     overrideCabal
       (drv: {
+        strictDeps = false;
         executableSystemDepends = runtimeExecDeps;
         enableSharedExecutables = false;
 
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 8e9cbc533f30..39c09a1d12ec 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -260,6 +260,7 @@ in
   enableExternalInterpreter ?
     isCross && crossSupport.canProxyTH && crossSupport.needsExternalInterpreterSetup,
   __darwinAllowLocalNetworking ? false,
+  strictDeps ? true,
 }@args:
 
 assert editedCabalFile != null -> revision != null;
@@ -1146,5 +1147,6 @@ lib.fix (
     // optionalAttrs (__darwinAllowLocalNetworking || args ? __darwinAllowLocalNetworking) {
       inherit __darwinAllowLocalNetworking;
     }
+    // optionalAttrs (strictDeps || args ? strictDeps) { inherit strictDeps; }
   )
 )
