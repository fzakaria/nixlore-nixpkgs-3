From: "Marcus Crestani" <marcus@crestani.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshpass: Enable on OS X.
Date: Thu, 19 Nov 2015 07:48:53 +0000
Message-ID: <11142.patch.fb9a2f6c12f8@nixpkgs.nixlore.dev>
In-Reply-To: <11142@nixpkgs.nixlore.dev>
References: <11142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11142/commits/fb9a2f6c12f87e77305f96ce6c93d5d2b721fcc7
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sshpass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/sshpass/default.nix b/pkgs/tools/networking/sshpass/default.nix
index 3a8e106155f3..95212b00beb1 100644
--- a/pkgs/tools/networking/sshpass/default.nix
+++ b/pkgs/tools/networking/sshpass/default.nix
@@ -13,6 +13,6 @@ stdenv.mkDerivation rec {
     homepage = http://sourceforge.net/projects/sshpass/;
     description = "Non-interactive ssh password auth";
     maintainers = [ stdenv.lib.maintainers.madjar ];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
