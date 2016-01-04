From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] androidsdk: re-inherit androidsdk_4_4 in all-packages
Date: Mon, 04 Jan 2016 00:49:23 +0000
Message-ID: <12122.patch.4694cd2e8709@nixpkgs.nixlore.dev>
In-Reply-To: <12122@nixpkgs.nixlore.dev>
References: <12122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12122/commits/4694cd2e8709f66c4c329867f4b086156ba17191
X-GitHub-Login: mkovaxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was removed in f93e14fa766112bdb178ecdca8b1b83c36657797
but is still used by the `idea` expression.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ed555a0ce39..0a7fd7b42788 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -629,7 +629,7 @@ let
     pkgs_i686 = pkgsi686Linux;
   };
 
-  inherit (androidenv)  androidndk;
+  inherit (androidenv) androidsdk_4_4 androidndk;
 
   androidsdk = androidenv.androidsdk_6_0;
 
