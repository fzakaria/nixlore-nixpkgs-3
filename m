From: "nawal husnoo" <nawal@husnoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] attempt to have simulavr but missing libbfd
Date: Sun, 26 Feb 2017 16:46:50 +0000
Message-ID: <23220.patch.a42446dbb511@nixpkgs.nixlore.dev>
In-Reply-To: <23220@nixpkgs.nixlore.dev>
References: <23220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23220/commits/a42446dbb511bf31315ac250af13923dc0f65695
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/avr/simulavr/default.nix | 26 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 ++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/avr/simulavr/default.nix

diff --git a/pkgs/development/avr/simulavr/default.nix b/pkgs/development/avr/simulavr/default.nix
new file mode 100644
index 000000000000..82795554bfd4
--- /dev/null
+++ b/pkgs/development/avr/simulavr/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, python, doxygen, tcl, tk, binutils }:
+
+stdenv.mkDerivation rec {
+  name = "simulavr";
+
+  src = fetchurl {
+    url = "http://download.savannah.nongnu.org/releases/simulavr/simulavr-1.0.0.tar.gz";
+    sha256 = "39d93faa3eeae2bee15f682dd6a48fb4d4366addd12a2abebb04c99f87809be7";
+  };
+
+  configureFlags = [
+    "--enable-python"
+    "--enable-doxygen-doc"
+    "--enable-tcl"
+    "--with-bfd=${binutils}/lib/libbfd.la"
+  ];
+  
+  buildInputs = [ python doxygen tcl tk binutils];
+
+  meta = {
+    description = "";
+    homepage    = http://www.nongnu.org/simulavr/;
+    license     = stdenv.lib.licenses.gpl2;
+    platforms   = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 540198d3b042..1cd2bcf004b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15082,6 +15082,10 @@ with pkgs;
 
   shutter = callPackage ../applications/graphics/shutter { };
 
+
+  simulavr = callPackage ../development/avr/simulavr { };
+
+
   simple-scan = callPackage ../applications/graphics/simple-scan { };
 
   siproxd = callPackage ../applications/networking/siproxd { };
