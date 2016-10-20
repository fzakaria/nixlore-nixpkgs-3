From: "Hans-Christian Esperer" <hc@hcesperer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Works only under linux
Date: Thu, 20 Oct 2016 13:08:06 +0000
Message-ID: <19719.patch.3b96bfd1c68f@nixpkgs.nixlore.dev>
In-Reply-To: <19719@nixpkgs.nixlore.dev>
References: <19719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19719/commits/3b96bfd1c68fb63de0af4f28ee327caaed76db90
X-GitHub-Login: hce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fpm2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/fpm2/default.nix b/pkgs/tools/security/fpm2/default.nix
index 8d3ead99b6ba..8bb3cba15c46 100644
--- a/pkgs/tools/security/fpm2/default.nix
+++ b/pkgs/tools/security/fpm2/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     description = "FPM2 is GTK2 port from Figaro's Password Manager originally developed by John Conneely, with some new enhancements.";
     homepage    = http://als.regnet.cz/fpm2/;
     license     = licenses.gpl2;
-    platforms   = platforms.all;
+    platforms   = platforms.linux;
     maintainers = with maintainers; [ hce ];
   };
 }
