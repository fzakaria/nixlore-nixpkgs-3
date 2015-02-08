From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] vimPlugins.YouCompleteMe: name should reflect revision
Date: Sun, 08 Feb 2015 19:23:00 +0000
Message-ID: <6237.patch.525a318a0f76@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/525a318a0f7696d8ebce2843de80f0feaed9c130
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 3bd90143f1bf..ae9a671f70be 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -527,14 +527,15 @@ rec {
     };
   };
 
-  YouCompleteMe = addRtp "${rtpPath}/youcompleteme" (stdenv.mkDerivation {
+  YouCompleteMe = addRtp "${rtpPath}/youcompleteme" (stdenv.mkDerivation rec {
+    rev = "035b6ca862da3bba0ab8aad388a485758311a464";
     src = fetchgit {
+      inherit rev;
       url = "https://github.com/Valloric/YouCompleteMe.git";
-      rev = "035b6ca862da3bba0ab8aad388a485758311a464";
       sha256 = "9cd8fc8bb9b35e7a164d62fa8e3a1bd3be7e18f4d46c78b5827612f32b9541d5";
      };
 
-    name = "vimplugin-youcompleteme-2014-10-06";
+    name = "vimplugin-youcompleteme-${rev}";
 
     buildInputs = [ python cmake llvmPackages.clang ];
 
