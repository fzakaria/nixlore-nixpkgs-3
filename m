From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Remove superfluous stripDebugList
Date: Mon, 09 May 2016 22:59:50 +0000
Message-ID: <15339.patch.0c718edadc30@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339/commits/0c718edadc306d4e34a77c89bc3489287d683928
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/avr-gcc-with-avr-libc/default.nix           | 12 ++++++++++--
 pkgs/os-specific/linux/syslinux/default.nix          |  2 --
 pkgs/servers/http/apache-httpd/2.2.nix               |  2 --
 3 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix b/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix
index 237c4e4027f1..b2b0f131b01e 100644
--- a/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix
+++ b/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix
@@ -28,8 +28,10 @@ stdenv.mkDerivation {
 
   hardeningDisable = [ "format" ];
 
-  # Make sure we don't strip the libraries in lib/gcc/avr.
-  stripDebugList= [ "bin" "avr/bin" "libexec" ];
+  dontStripList = [
+    "lib/gcc/avr"   # Stripping here makes the whole toolchain unstable
+    "avr/lib"       # Avr binaries need to be stripped with avr-strip; see below.
+  ];
 
   installPhase = ''
     # important, without this gcc won't find the binutils executables
@@ -67,6 +69,12 @@ stdenv.mkDerivation {
     popd
   '';
 
+  postFixup = ''
+    # Strip avr/lib with avr-strip
+    alias strip=$out/bin/avr-strip
+    dontStripList= stripDirs "avr/strip" "''${stripDebugFlags:--S}"
+  '';
+
   meta = with stdenv.lib; {
     description = "AVR development environment including binutils, avr-gcc and avr-libc";
     # I've tried compiling the packages separately.. too much hassle. This just works. Fine.
diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
index f4ad94b5085c..3a16613669ab 100644
--- a/pkgs/os-specific/linux/syslinux/default.nix
+++ b/pkgs/os-specific/linux/syslinux/default.nix
@@ -24,8 +24,6 @@ stdenv.mkDerivation rec {
     substituteInPlace utils/ppmtolss16 gpxe/src/Makefile --replace /usr/bin/perl $(type -P perl)
   '';
 
-  stripDebugList = "bin sbin share/syslinux/com32";
-
   makeFlags = [
     "BINDIR=$(out)/bin"
     "SBINDIR=$(out)/sbin"
diff --git a/pkgs/servers/http/apache-httpd/2.2.nix b/pkgs/servers/http/apache-httpd/2.2.nix
index 8cab241f85c0..f2115017f8a9 100644
--- a/pkgs/servers/http/apache-httpd/2.2.nix
+++ b/pkgs/servers/http/apache-httpd/2.2.nix
@@ -56,8 +56,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  stripDebugList = "lib modules bin";
-
   postInstall = ''
     mkdir -p $doc/share/doc/httpd
     mv $out/manual $doc/share/doc/httpd
