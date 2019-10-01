From: "Konstantinos Sideris" <siderisk@auth.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] haskellPackages.OpenAL: link with the OpenAL framework on Darwin
Date: Tue, 01 Oct 2019 05:05:31 +0000
Message-ID: <70150.patch.7f6f905b55a7@nixpkgs.nixlore.dev>
In-Reply-To: <70150@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150/commits/7f6f905b55a7444b8a178c458cc05466d25d0417
X-GitHub-Login: mujx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing framework caused a build failure on Darwin. see #68306
---
 pkgs/development/haskell-modules/configuration-nix.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index ec9f4285f87c..df3f70a35ff0 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -99,6 +99,12 @@ self: super: builtins.intersectAttrs super {
 
   niv = enableSeparateBinOutput super.niv;
 
+  # Ensure the necessary frameworks for Darwin.
+  OpenAL = overrideCabal super.OpenAL (drv: {
+    librarySystemDepends = drv.librarySystemDepends
+      ++ pkgs.lib.optionals pkgs.stdenv.isDarwin [ pkgs.darwin.apple_sdk.frameworks.OpenAL ];
+  });
+
   ghcid = enableSeparateBinOutput super.ghcid;
 
   hzk = overrideCabal super.hzk (drv: {
