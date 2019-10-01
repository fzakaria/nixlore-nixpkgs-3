From: "Konstantinos Sideris" <siderisk@auth.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.proteaaudio: link with the AudioToolbox framework on Darwin
Date: Tue, 01 Oct 2019 05:34:26 +0000
Message-ID: <70152.patch.c4a42a726d04@nixpkgs.nixlore.dev>
In-Reply-To: <70152@nixpkgs.nixlore.dev>
References: <70152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70152/commits/c4a42a726d049244b3b6eee789d78cc048a74cf4
X-GitHub-Login: mujx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is currently failing on Darwin due to missing headers. see #70151
---
 pkgs/development/haskell-modules/configuration-nix.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index acab791e9639..81662b4e9daa 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -104,6 +104,11 @@ self: super: builtins.intersectAttrs super {
     then addExtraLibrary super.OpenAL pkgs.darwin.apple_sdk.frameworks.OpenAL
     else super.OpenAL;
 
+  # Ensure the necessary frameworks for Darwin.
+  proteaaudio = if pkgs.stdenv.isDarwin
+    then addExtraLibrary super.proteaaudio pkgs.darwin.apple_sdk.frameworks.AudioToolbox
+    else super.proteaaudio;
+
   ghcid = enableSeparateBinOutput super.ghcid;
 
   hzk = overrideCabal super.hzk (drv: {
