From: "tv" <tv@shackspace.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsdate: blacklist darwin
Date: Sat, 28 Feb 2015 08:13:33 +0000
Message-ID: <6600.patch.11fba9015c64@nixpkgs.nixlore.dev>
In-Reply-To: <6600@nixpkgs.nixlore.dev>
References: <6600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6600/commits/11fba9015c645fc262ca27c0e91ca28245f4ba64
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

refs http://hydra.nixos.org/build/19975753
---
 pkgs/tools/networking/tlsdate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tlsdate/default.nix b/pkgs/tools/networking/tlsdate/default.nix
index eea7dfcccacf..ae23978a7563 100644
--- a/pkgs/tools/networking/tlsdate/default.nix
+++ b/pkgs/tools/networking/tlsdate/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Secure parasitic rdate replacement";
     homepage = https://github.com/ioerror/tlsdate;
-    platforms = stdenv.lib.platforms.all;
     maintainers = [ stdenv.lib.maintainers.tv ];
+    platforms = stdenv.lib.platforms.allBut [ "darwin" ];
   };
 }
