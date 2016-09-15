From: "Zero King" <l2dy@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hping: broken on darwin
Date: Thu, 15 Sep 2016 16:47:08 +0000
Message-ID: <18632.patch.9dd29aefb50e@nixpkgs.nixlore.dev>
In-Reply-To: <18632@nixpkgs.nixlore.dev>
References: <18632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18632/commits/9dd29aefb50e9b41a422ac2cd557e0161b5ad41e
X-GitHub-Login: l2dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/hping/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/hping/default.nix b/pkgs/tools/networking/hping/default.nix
index 23322d5b8f22..ae09755000bf 100644
--- a/pkgs/tools/networking/hping/default.nix
+++ b/pkgs/tools/networking/hping/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A command-line oriented TCP/IP packet assembler/analyzer";
     homepage = "http://www.hping.org/";
-    license = stdenv.lib.licenses.gpl2;
-    platforms = stdenv.lib.platforms.all;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
   };
 }
