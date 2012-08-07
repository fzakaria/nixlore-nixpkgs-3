From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] add infinality patches
Date: Tue, 07 Aug 2012 04:58:49 +0000
Message-ID: <89.patch.27fec0aa26d4@nixpkgs.nixlore.dev>
In-Reply-To: <89@nixpkgs.nixlore.dev>
References: <89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89/commits/27fec0aa26d44716134a86efaf48209be7c46138
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/freetype/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index a2d14be50017..ef2d370981a5 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -18,6 +18,16 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = stdenv.lib.optionalString useEncumberedCode
     "-DFT_CONFIG_OPTION_SUBPIXEL_RENDERING=1";
 
+  infinality_patch =
+    let infinality_base_URL = "http://www.infinality.net/fedora/linux/zips";
+        patch_file_name = "freetype-infinality-2.4.10-20120616_01-x86_64.tar.bz2";
+    in fetchurl {
+      url = "${infinality_base_URL}/${patch_file_name}";
+      sha256 = "0n2z8iklb10in4hg4wdgyhir4nl94ry8zd94wvdyq8dbzm4v33nw";
+    };
+
+  patches = [ infinality_patch ];
+
   # The asm for armel is written with the 'asm' keyword.
   CFLAGS = stdenv.lib.optionalString stdenv.isArm "-std=gnu99";
 
