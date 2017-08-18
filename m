From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/usbguard: add maintainer and fix style
Date: Fri, 18 Aug 2017 04:21:58 +0000
Message-ID: <28363.patch.b7709c87ad39@nixpkgs.nixlore.dev>
In-Reply-To: <28363@nixpkgs.nixlore.dev>
References: <28363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28363/commits/b7709c87ad39bf4ef2c65f77c80cb8eabdaa1905
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                         | 1 +
 pkgs/os-specific/linux/usbguard/default.nix | 6 ++----
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 727fd2091c99..1a66043aadf7 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -575,6 +575,7 @@
   thoughtpolice = "Austin Seipp <aseipp@pobox.com>";
   timbertson = "Tim Cuthbertson <tim@gfxmonk.net>";
   titanous = "Jonathan Rudenberg <jonathan@titanous.com>";
+  tnias = "Philipp Bartsch <phil@grmr.de>";
   tohl = "Tomas Hlavaty <tom@logand.com>";
   tokudan = "Daniel Frank <git@danielfrank.net>";
   tomberek = "Thomas Bereknyei <tomberek@gmail.com>";
diff --git a/pkgs/os-specific/linux/usbguard/default.nix b/pkgs/os-specific/linux/usbguard/default.nix
index 4af864b83e54..b88d96e02a44 100644
--- a/pkgs/os-specific/linux/usbguard/default.nix
+++ b/pkgs/os-specific/linux/usbguard/default.nix
@@ -7,11 +7,8 @@
 }:
 
 with stdenv.lib;
-let
-  xor = a: b: (a || b) && (!(a && b));
-in
 
-assert xor (libgcrypt != null) (libsodium != null);
+assert libgcrypt != null -> libsodium == null;
 
 stdenv.mkDerivation rec {
   version = "0.7.0";
@@ -66,5 +63,6 @@ stdenv.mkDerivation rec {
     description = "The USBGuard software framework helps to protect your computer against BadUSB.";
     homepage = "https://dkopecek.github.io/usbguard/";
     license = licenses.gpl2;
+    maintainers = [ maintainers.tnias ];
   };
 }
