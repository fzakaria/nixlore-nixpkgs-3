From: "Tom Bereknyei" <tom@dds.mil>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove aarch64
Date: Wed, 10 Oct 2018 03:06:48 +0000
Message-ID: <48140.patch.1257035316f4@nixpkgs.nixlore.dev>
In-Reply-To: <48140@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140/commits/1257035316f4ac6f39cc1cd012b8e87696d4663d
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/guacamole/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/guacamole/default.nix b/pkgs/servers/guacamole/default.nix
index 0d74e6696727..c81b9f68d9ef 100644
--- a/pkgs/servers/guacamole/default.nix
+++ b/pkgs/servers/guacamole/default.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     homepage = "https://guacamole.incubator.apache.org/";
     maintainers = [ stdenv.lib.maintainers.tomberek ];
     license = licenses.asl20;
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" "i686-linux" ];
   };
 }
