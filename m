From: "Konstantinos Sideris" <siderisk@auth.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Use if-then statement
Date: Tue, 01 Oct 2019 05:05:35 +0000
Message-ID: <70150.patch.7c4b7b83fe41@nixpkgs.nixlore.dev>
In-Reply-To: <70150@nixpkgs.nixlore.dev>
References: <70150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70150/commits/7c4b7b83fe413eeb58045553ffe709051adcc7f2
X-GitHub-Login: mujx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 43f84fdd5d80..acab791e9639 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -100,7 +100,9 @@ self: super: builtins.intersectAttrs super {
   niv = enableSeparateBinOutput super.niv;
 
   # Ensure the necessary frameworks for Darwin.
-  OpenAL = addExtraLibrary super.OpenAL (pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.apple_sdk.frameworks.OpenAL);
+  OpenAL = if pkgs.stdenv.isDarwin
+    then addExtraLibrary super.OpenAL pkgs.darwin.apple_sdk.frameworks.OpenAL
+    else super.OpenAL;
 
   ghcid = enableSeparateBinOutput super.ghcid;
 
