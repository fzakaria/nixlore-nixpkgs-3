From: "Paul Colomiets" <paul@colomiets.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix vimPlugins
Date: Mon, 16 Jun 2014 22:04:05 +0000
Message-ID: <2984.patch.6cc0c9647da6@nixpkgs.nixlore.dev>
In-Reply-To: <2984@nixpkgs.nixlore.dev>
References: <2984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2984/commits/6cc0c9647da610b4510cc2c581641bc516d3a816
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3ba6a64df2f..cdc845787636 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11117,7 +11117,7 @@ let
 
   viewnior = callPackage ../applications/graphics/viewnior { };
 
-  vimPlugins = callPackage ../misc/vim-plugins { };
+  vimPlugins = recurseIntoAttrs (callPackage ../misc/vim-plugins { });
 
   vimprobable2 = callPackage ../applications/networking/browsers/vimprobable2 {
     webkit = webkitgtk2;
