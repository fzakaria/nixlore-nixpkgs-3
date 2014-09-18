From: "Dmitry V" <savraz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed minor issues
Date: Thu, 18 Sep 2014 12:19:07 +0000
Message-ID: <4141.patch.6f1ede00f405@nixpkgs.nixlore.dev>
In-Reply-To: <4141@nixpkgs.nixlore.dev>
References: <4141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4141/commits/6f1ede00f405f05b0c481b9d45b4754f3240398a
X-GitHub-Login: Eternity-Yarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                          | 1 +
 pkgs/os-specific/linux/seturgent/default.nix | 7 ++++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index c52b66380399..9c1d0742fa1e 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -128,6 +128,7 @@
   wjlroe = "William Roe <willroe@gmail.com>";
   wkennington = "William A. Kennington III <william@wkennington.com>";
   wmertens = "Wout Mertens <Wout.Mertens@gmail.com>";
+  yarr = "Dmitry V. <savraz@gmail.com>";
   z77z = "Marco Maggesi <maggesi@math.unifi.it>";
   zef = "Zef Hemel <zef@zef.me>";
   zimbatm = "zimbatm <zimbatm@zimbatm.com>";
diff --git a/pkgs/os-specific/linux/seturgent/default.nix b/pkgs/os-specific/linux/seturgent/default.nix
index d70c91431f3d..9e2d6ee0e7d9 100644
--- a/pkgs/os-specific/linux/seturgent/default.nix
+++ b/pkgs/os-specific/linux/seturgent/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, libX11, xproto, xdotool, pkgs }:
+{ stdenv, fetchurl, libX11, xproto, xdotool, unzip }:
 
 stdenv.mkDerivation {
   name = "seturgent";
@@ -9,7 +9,7 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [
-    libX11 xproto pkgs.unzip
+    libX11 xproto unzip
   ];
 
   installPhase = ''
@@ -18,7 +18,8 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-      description = "Set an applications urgency hint (or not)";
+      description = "Set an application's urgency hint (or not)";
+      maintainers = [ stdenv.lib.maintainers.yarr ];
       homepage = https://github.com/hiltjo/seturgent;
       license = stdenv.lib.licenses.mit;
   };
