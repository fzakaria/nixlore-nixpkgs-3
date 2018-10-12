From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] avrgcc: rename to avrgcc-unwrapped; add wrappers
Date: Fri, 12 Oct 2018 18:01:42 +0000
Message-ID: <48278.patch.48619a316f40@nixpkgs.nixlore.dev>
In-Reply-To: <48278@nixpkgs.nixlore.dev>
References: <48278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48278/commits/48619a316f40bcb5d90450276e8431309d5ab1b0
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrappers supply flags so that avr-gcc and avr-g++ can
find necessary headers and libraries.

Fixes #48205
---
 pkgs/development/misc/avr/gcc/wrapper.nix  | 21 +++++++++++++++++++++
 pkgs/development/misc/avr/libc/default.nix |  4 ++--
 pkgs/top-level/all-packages.nix            |  8 +++++---
 3 files changed, 28 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/misc/avr/gcc/wrapper.nix

diff --git a/pkgs/development/misc/avr/gcc/wrapper.nix b/pkgs/development/misc/avr/gcc/wrapper.nix
new file mode 100644
index 000000000000..075feeee65fa
--- /dev/null
+++ b/pkgs/development/misc/avr/gcc/wrapper.nix
@@ -0,0 +1,21 @@
+# Setup paths needed by avrgcc-unwrapped
+{ stdenv, writeText, makeWrapper, avrgcc-unwrapped, avrlibc }:
+stdenv.mkDerivation rec {
+  name = "avr-gcc-wrapper-${version}";
+  version = stdenv.lib.strings.getVersion avrgcc-unwrapped.name;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ avrgcc-unwrapped avrlibc ];
+  builder = writeText "builder.sh" ''
+    source $stdenv/setup
+    mkdir -p $out/bin $out/lib
+    for exe in gcc g++; do
+      makeWrapper "${avrgcc-unwrapped}/bin/avr-$exe" "$out/bin/avr-$exe" --add-flags "-B${avrlibc}/avr/lib -isystem ${avrlibc}/avr/include"
+    done
+    ln -s ${avrgcc-unwrapped}/lib/* $out/lib
+  '';
+  meta = with stdenv.lib; {
+    description = "GNU Compiler Collection, version ${version} for AVR microcontrollers";
+    license = licenses.gpl3Plus;
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/development/misc/avr/libc/default.nix b/pkgs/development/misc/avr/libc/default.nix
index 039846d5fcfb..a85155445141 100644
--- a/pkgs/development/misc/avr/libc/default.nix
+++ b/pkgs/development/misc/avr/libc/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, avrgcc, avrbinutils, automake, autoconf }:
+{ stdenv, fetchurl, avrgcc-unwrapped, avrbinutils, automake, autoconf }:
 
 let
   version = "2.0.0";
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     sha256 = "15svr2fx8j6prql2il2fc0ppwlv50rpmyckaxx38d3gxxv97zpdj";
   };
 
-  buildInputs = [ avrgcc avrbinutils automake autoconf ];
+  buildInputs = [ avrgcc-unwrapped avrbinutils automake autoconf ];
   configurePhase = ''
     unset LD
     unset AS
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33a2b6455a23..af883f5c66da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7872,11 +7872,13 @@ with pkgs;
 
   avrgcclibc = throw "avrgcclibs are now separate packages, install avrbinutils, avrgcc and avrlibc";
 
-  avrbinutils = callPackage ../development/misc/avr/binutils {};
+  avrbinutils      = callPackage ../development/misc/avr/binutils {};
 
-  avrgcc      = callPackage ../development/misc/avr/gcc {};
+  avrgcc-unwrapped = callPackage ../development/misc/avr/gcc {};
 
-  avrlibc     = callPackage ../development/misc/avr/libc {};
+  avrgcc           = callPackage ../development/misc/avr/gcc/wrapper.nix {};
+
+  avrlibc          = callPackage ../development/misc/avr/libc {};
 
   avr8burnomat = callPackage ../development/misc/avr8-burn-omat { };
 
