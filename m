From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.llvm-tf: link through Accelerate on Darwin
Date: Sun, 20 Dec 2026 08:02:23 +0000
Message-ID: <604974.patch.5516518340b9@nixpkgs.nixlore.dev>
In-Reply-To: <604974@nixpkgs.nixlore.dev>
References: <604974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604974/commits/5516518340b970d085a004fe9a988a44b528131a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 44a0baff0e67..c767e65c0cc1 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -24,6 +24,14 @@ self: super:
 
     double-conversion = addExtraLibrary pkgs.libcxx super.double-conversion;
 
+    # vecLib has to be linked through Accelerate
+    llvm-tf = overrideCabal (drv: {
+      postPatch = (drv.postPatch or "") + ''
+        substituteInPlace llvm-tf.cabal \
+          --replace-fail 'Frameworks: vecLib' 'Frameworks: Accelerate'
+      '';
+    }) super.llvm-tf;
+
     # darwin doesn't have sub-second resolution
     # https://github.com/hspec/mockery/issues/11
     mockery = overrideCabal (drv: {
