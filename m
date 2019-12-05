From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] webkitgtk: add gnome3 maintainers
Date: Thu, 05 Dec 2019 11:19:23 +0000
Message-ID: <75043.patch.c2ba06d09f8f@nixpkgs.nixlore.dev>
In-Reply-To: <75043@nixpkgs.nixlore.dev>
References: <75043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75043/commits/c2ba06d09f8f2673bbd71a417683b3e19aceb845
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 30c077f271bb..d1e171566eea 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -50,6 +50,7 @@
 , libseccomp
 , xdg-dbus-proxy
 , substituteAll
+, gnome3
 }:
 
 assert enableGeoLocation -> geoclue2 != null;
@@ -168,6 +169,6 @@ stdenv.mkDerivation rec {
     license = licenses.bsd2;
     platforms = platforms.linux;
     hydraPlatforms = [];
-    maintainers = with maintainers; [];
+    maintainers = gnome3.maintainers;
   };
 }
