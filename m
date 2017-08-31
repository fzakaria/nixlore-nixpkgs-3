From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netmask: use autoreconfHook
Date: Thu, 31 Aug 2017 18:29:13 +0000
Message-ID: <28800.patch.79527c219687@nixpkgs.nixlore.dev>
In-Reply-To: <28800@nixpkgs.nixlore.dev>
References: <28800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28800/commits/79527c2196873c87056d470a0a6b7f83aba2cee9
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netmask/default.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/networking/netmask/default.nix b/pkgs/tools/networking/netmask/default.nix
index ae2e9cc79f64..52727163704b 100644
--- a/pkgs/tools/networking/netmask/default.nix
+++ b/pkgs/tools/networking/netmask/default.nix
@@ -1,7 +1,6 @@
-{stdenv, fetchFromGitHub, automake, autoconf, texinfo}:
+{ stdenv, fetchFromGitHub, autoreconfHook, texinfo }:
 
-stdenv.mkDerivation rec
-{
+stdenv.mkDerivation rec {
   name = "netmask-${version}";
   version = "2.4.3";
 
@@ -12,18 +11,14 @@ stdenv.mkDerivation rec
     sha256 = "1n6b9f60j7hfdbpbppgkhz3lr7pg963bxnfrq95i1d49xmx41f87";
   };
 
-  buildInputs = [ automake autoconf texinfo ];
+  buildInputs = [ texinfo ];
+  nativeBuildInputs = [ autoreconfHook ];
 
-  preConfigure = ''
-  ./autogen
-  '';
-
-  meta =
-  {
+  meta = with stdenv.lib; {
     homepage = https://github.com/tlby/netmask;
     description = "An IP address formatting tool ";
-    license = stdenv.lib.licenses.gpl2;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.jensbin ];
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.jensbin ];
   };
 }
