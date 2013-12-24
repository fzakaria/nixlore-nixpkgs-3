From: "Tomasz Kontusz" <tomasz.kontusz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change pmount download address and add platforms
Date: Tue, 24 Dec 2013 08:25:34 +0000
Message-ID: <1406.patch.69c5e427ec15@nixpkgs.nixlore.dev>
In-Reply-To: <1406@nixpkgs.nixlore.dev>
References: <1406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1406/commits/69c5e427ec1590b086845ccdc35557e59e92936e
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The URL change is needed as alioth.debian.org is forcing HTTPS with CA we don't recognize.
---
 pkgs/os-specific/linux/pmount/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/pmount/default.nix b/pkgs/os-specific/linux/pmount/default.nix
index 4d555f59c37e..f966180a8b69 100644
--- a/pkgs/os-specific/linux/pmount/default.nix
+++ b/pkgs/os-specific/linux/pmount/default.nix
@@ -8,10 +8,11 @@
 assert stdenv.lib.hasSuffix "/" mediaDir;
 
 stdenv.mkDerivation rec {
-  name = "pmount-0.9.23";
+  name = "pmount-${version}";
+  version = "0.9.23";
 
   src = fetchurl {
-    url = "https://alioth.debian.org/frs/download.php/3310/${name}.tar.gz";
+    url = "mirror://debian/pool/main/p/pmount/pmount_${version}.orig.tar.bz2";
     sha256 = "db38fc290b710e8e9e9d442da2fb627d41e13b3ee80326c15cc2595ba00ea036";
   };
 
@@ -36,5 +37,6 @@ stdenv.mkDerivation rec {
     homepage = http://pmount.alioth.debian.org/;
     description = "Mount removable devices as normal user";
     license = "GPLv2";
+    platforms = stdenv.lib.platforms.linux;
   };
 }
