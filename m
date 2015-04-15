From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] i2p: fix platform
Date: Wed, 15 Apr 2015 11:02:59 +0000
Message-ID: <7392.patch.2c6fbdefad03@nixpkgs.nixlore.dev>
In-Reply-To: <7392@nixpkgs.nixlore.dev>
References: <7392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7392/commits/2c6fbdefad035963793b51fb24e5323b65cd33bf
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/i2p/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
index 088e8e8de7fa..9f44a8d84a5e 100644
--- a/pkgs/tools/networking/i2p/default.nix
+++ b/pkgs/tools/networking/i2p/default.nix
@@ -1,8 +1,5 @@
 { stdenv, procps, coreutils, fetchurl, openjdk8, ant, gcj, gettext }:
 
-# TODO: support other systems, just copy appropriate lib/wrapper.. to $out
-assert stdenv.system != "x86_64-linux";
-
 stdenv.mkDerivation rec {
   name = "i2p-0.9.18";
   src = fetchurl {
@@ -36,6 +33,7 @@ stdenv.mkDerivation rec {
     description = "Applications and router for I2P, anonymity over the Internet";
     maintainers = [ stdenv.lib.maintainers.joelmo ];
     licenses = licenses.gpl2;
-    platforms = platforms.linux;
+    # TODO: support other systems, just copy appropriate lib/wrapper.. to $out
+    platforms = [ "x86_64-linux" ];
   };
 }
