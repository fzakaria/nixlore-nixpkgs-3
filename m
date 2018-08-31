From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvmi: fix RUNPATH for loading libxenctrl
Date: Fri, 31 Aug 2018 13:00:19 +0000
Message-ID: <45865.patch.60e62f95e5ba@nixpkgs.nixlore.dev>
In-Reply-To: <45865@nixpkgs.nixlore.dev>
References: <45865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45865/commits/60e62f95e5baaba66b98d5f8a6cb5fa9321a1b75
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This integrates the changes proposed by @xeji here:
https://github.com/NixOS/nixpkgs/pull/45865#issuecomment-418293059
---
 pkgs/development/libraries/libvmi/default.nix     | 10 ++++++++--
 pkgs/development/libraries/libvmi/libxenctrl.diff | 13 -------------
 2 files changed, 8 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/development/libraries/libvmi/libxenctrl.diff

diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
index 672804b7f398..44b2a81b2d3c 100644
--- a/pkgs/development/libraries/libvmi/default.nix
+++ b/pkgs/development/libraries/libvmi/default.nix
@@ -15,6 +15,7 @@ with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "libvmi-${version}";
   version = "0.12.0";
+  libVersion = "0.0.12";
 
   src = fetchFromGitHub {
     owner = "libvmi";
@@ -23,13 +24,18 @@ stdenv.mkDerivation rec {
     sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
   };
 
-  patches = optional xenSupport ./libxenctrl.diff;
-
   buildInputs = [ glib libvirt json_c ] ++ (optional xenSupport xen);
   nativeBuildInputs = [ autoreconfHook bison flex pkgconfig ];
 
   configureFlags = optional (!xenSupport) "--disable-xen";
 
+  # libvmi uses dlopen() for the xen libraries, however autoPatchelfHook doesn't work here
+  postFixup = optionalString xenSupport ''
+    libvmi="$out/lib/libvmi.so.${libVersion}"
+    oldrpath=$(patchelf --print-rpath "$libvmi")
+    patchelf --set-rpath "$oldrpath:${makeLibraryPath [ xen ]}" "$libvmi"
+  '';
+
   meta = with stdenv.lib; {
     homepage = "http://libvmi.com/";
     description = "A C library for virtual machine introspection";
diff --git a/pkgs/development/libraries/libvmi/libxenctrl.diff b/pkgs/development/libraries/libvmi/libxenctrl.diff
deleted file mode 100644
index 74510bbedc74..000000000000
--- a/pkgs/development/libraries/libvmi/libxenctrl.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/libvmi/Makefile.am b/libvmi/Makefile.am
-index cbf3868..bddd215 100644
---- a/libvmi/Makefile.am
-+++ b/libvmi/Makefile.am
-@@ -123,7 +123,7 @@ lib_LTLIBRARIES= libvmi.la
- libvmi_la_SOURCES= $(h_public) $(h_private) $(drivers) $(os) $(c_sources)
- libvmi_la_CFLAGS= -fvisibility=hidden $(GLIB_CFLAGS)
- libvmi_la_CFLAGS+= -Wall -Wextra
--libvmi_la_LDFLAGS= $(GLIB_LIBS) -no-undefined
-+libvmi_la_LDFLAGS= $(GLIB_LIBS) -lxenctrl -no-undefined
- libvmi_la_LDFLAGS+= -version-info $(VERSION)
- 
- if CONFIGFILE
