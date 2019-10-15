From: "Sebastien Lavoie" <sebastien.lavoie@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnome3.libgda: enable darwin builds
Date: Tue, 15 Oct 2019 18:17:05 +0000
Message-ID: <71200.patch.adc635f74e2d@nixpkgs.nixlore.dev>
In-Reply-To: <71200@nixpkgs.nixlore.dev>
References: <71200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71200/commits/adc635f74e2dbba129ce82a866ec6d5fdefbb3aa
X-GitHub-Login: lavoiesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgda/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
index 3cf5b05ee25c..a1871f6b2e65 100644
--- a/pkgs/development/libraries/libgda/default.nix
+++ b/pkgs/development/libraries/libgda/default.nix
@@ -48,6 +48,6 @@ assert postgresSupport -> postgresql != null;
     homepage = https://www.gnome-db.org/;
     license = [ licenses.lgpl2 licenses.gpl2 ];
     maintainers = gnome3.maintainers;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
