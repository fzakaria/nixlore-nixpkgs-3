From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] samsung-UnifiedLinuxDriver: fix meta
Date: Thu, 05 Mar 2015 14:40:37 +0000
Message-ID: <6676.patch.0c5169b53672@nixpkgs.nixlore.dev>
In-Reply-To: <6676@nixpkgs.nixlore.dev>
References: <6676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6676/commits/0c5169b5367268803ec9c686822ff924ec71b3d1
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/samsung/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/cups/drivers/samsung/default.nix b/pkgs/misc/cups/drivers/samsung/default.nix
index ab0c0dc25e48..3d111ec59428 100644
--- a/pkgs/misc/cups/drivers/samsung/default.nix
+++ b/pkgs/misc/cups/drivers/samsung/default.nix
@@ -27,9 +27,10 @@ stdenv.mkDerivation rec {
 
   builder = ./builder.sh;
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Samsung's Linux drivers; includes binaries without source code";
     homepage = "http://www.samsung.com/";
-    license = "samsung";  # Binary-only
+    license = licenses.unfree;
+    platforms = platforms.linux;
   };
 }
