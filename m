From: "Dejan Lukan" <dejan@proteansec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] libvmi: init at 3e4114
Date: Wed, 27 Jun 2018 22:44:47 +0000
Message-ID: <42683.patch.b03bdc33ac23@nixpkgs.nixlore.dev>
In-Reply-To: <42683@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683/commits/b03bdc33ac233a8505f3f7a9b2e1a19911e9fcd8
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvmi/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++--
 2 files changed, 35 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/libvmi/default.nix

diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
new file mode 100644
index 000000000000..42b7065a052b
--- /dev/null
+++ b/pkgs/development/libraries/libvmi/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, xen, which, autoreconfHook, fetchFromGitHub, yacc, bison, flex, glib, libtool, autoconf, automake, pkgconfig, libvirt }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "libvmi-${version}";
+  version = "${stdenv.lib.strings.substring 0 7 rev}-2017-05-27";
+  rev = "3e4114a64f012f1d3e2eb660bc65dcd130295d49";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "libvmi";
+    repo = "libvmi";
+    sha256 = "0vbmrj0ij19i55afkqj64q7sgh0scpwk3c99qx6p6gn1qcy2wdss";
+  };
+
+  buildInputs = [ glib xen which libvirt ];
+  nativeBuildInputs = [ autoreconfHook yacc bison flex libtool autoconf automake pkgconfig ];
+
+  meta = with stdenv.lib; {
+    homepage = "http://libvmi.com/";
+    description = "A C library for virtual machine introspection";
+    longDescription = ''
+      LibVMI is a C library with Python bindings that makes it easy to monitor the low-level
+      details of a running virtual machine by viewing its memory, trapping on hardware events,
+      and accessing the vCPU registers.
+    '';
+    license = [ licenses.gpl3 licenses.lgpg ];
+    maintainers = with maintainers; [ eleanor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faa2d2db948f..7b27e1cd1f97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9103,6 +9103,8 @@ with pkgs;
 
   libvisual = callPackage ../development/libraries/libvisual { };
 
+  libvmi = callPackage ../development/libraries/libvmi { };
+
   libvncserver = callPackage ../development/libraries/libvncserver {};
 
   libviper = callPackage ../development/libraries/libviper { };
@@ -13355,7 +13357,7 @@ with pkgs;
   clipit = callPackage ../applications/misc/clipit { };
 
   cloud-print-connector = callPackage ../servers/cloud-print-connector { };
-  
+
   cmatrix = callPackage ../applications/misc/cmatrix { };
 
   cmus = callPackage ../applications/audio/cmus {
@@ -17791,7 +17793,7 @@ with pkgs;
   coqPackages_8_5 = mkCoqPackages_8_5 coqPackages_8_5;
   coqPackages_8_6 = mkCoqPackages_8_6 coqPackages_8_6;
   coqPackages = coqPackages_8_6;
-  
+
   coq_8_4 = coqPackages_8_4.coq;
   coq_8_5 = coqPackages_8_5.coq;
   coq_8_6 = coqPackages_8_6.coq;
