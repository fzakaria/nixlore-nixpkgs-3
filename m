From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmenu: build with Xft
Date: Fri, 19 Jun 2015 18:45:47 +0000
Message-ID: <8418.patch.a35263d75e53@nixpkgs.nixlore.dev>
In-Reply-To: <8418@nixpkgs.nixlore.dev>
References: <8418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8418/commits/a35263d75e53aaaddabc26b053d51e60fd83698d
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn’t make any sense to build dmenu without Xft. Really.
Extra bonus: getting rid of deprecated config.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26aa616b4e0b..4323c9a91212 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10793,7 +10793,7 @@ let
   djview4 = pkgs.djview;
 
   dmenu = callPackage ../applications/misc/dmenu {
-    enableXft = config.dmenu.enableXft or false;
+    enableXft = true;
   };
 
   dmenu2 = callPackage ../applications/misc/dmenu2 { };
