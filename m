From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libvmi: Add option to disable xen support
Date: Wed, 27 Jun 2018 22:44:50 +0000
Message-ID: <42683.patch.f8086e3e1e64@nixpkgs.nixlore.dev>
In-Reply-To: <42683@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683/commits/f8086e3e1e646dd875756b2ff9bc41514adc9db8
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvmi/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
index 2f1f7c314945..1a216f5f3b13 100644
--- a/pkgs/development/libraries/libvmi/default.nix
+++ b/pkgs/development/libraries/libvmi/default.nix
@@ -12,7 +12,8 @@
   pkgconfig,
   json_c,
   xen,
-  libvirt }:
+  libvirt,
+  xenSupport ? true }:
 
 with stdenv.lib;
 
@@ -27,9 +28,11 @@ stdenv.mkDerivation rec {
     sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
   };
 
-  buildInputs = [ glib which libvirt json_c xen ];
+  buildInputs = [ glib which libvirt json_c ] ++ (optional xenSupport xen);
   nativeBuildInputs = [ autoreconfHook yacc bison flex libtool autoconf automake pkgconfig ];
 
+  configureFlags = optional (!xenSupport) "--disable-xen";
+
   meta = with stdenv.lib; {
     homepage = "http://libvmi.com/";
     description = "A C library for virtual machine introspection";
