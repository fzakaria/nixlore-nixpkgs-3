From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonInterpreters.pypy{27,36}_prebuilt: 7.1.1 -> 7.3.0
Date: Tue, 14 Jan 2020 20:19:59 +0000
Message-ID: <77696.patch.95f2599781a0@nixpkgs.nixlore.dev>
In-Reply-To: <77696@nixpkgs.nixlore.dev>
References: <77696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77696/commits/95f2599781a05daaaf8279330c226e8352410621
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 14 ++++++--------
 .../interpreters/python/pypy/prebuilt.nix        | 16 ++++++++++++----
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index caf2e13bdf62..38ab99158849 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -182,13 +182,12 @@ in {
     self = pythonInterpreters.pypy27_prebuilt;
     sourceVersion = {
       major = "7";
-      minor = "1";
-      patch = "1";
+      minor = "3";
+      patch = "0";
     };
-    sha256 = "0rlx4x9xy9h989w6sy4h7lknm00956r30c5gjxwsvf8fhvq9xc3k"; # linux64
+    sha256 = "09lq7j439f1g33hp8pfd5zqnmngydwnsbvvd5bd3gila6xa0m5gl"; # linux64
     pythonVersion = "2.7";
     inherit passthruFun;
-    ncurses = ncurses5;
   };
 
   pypy36_prebuilt = callPackage ./pypy/prebuilt.nix {
@@ -196,13 +195,12 @@ in {
     self = pythonInterpreters.pypy36_prebuilt;
     sourceVersion = {
       major = "7";
-      minor = "1";
-      patch = "1";
+      minor = "3";
+      patch = "0";
     };
-    sha256 = "1c1xx6dm1n4xvh1vd3rcvyyixm5jm9rvzisji1a5bc9l38xzc540"; # linux64
+    sha256 = "0ml8mlk1wwsz256f6gygsrylv6x57yw9idl56fn21s1xykl4kmfk"; # linux64
     pythonVersion = "3.6";
     inherit passthruFun;
-    ncurses = ncurses5;
   };
 
   graalpython37 = callPackage ./graalpython/default.nix {
diff --git a/pkgs/development/interpreters/python/pypy/prebuilt.nix b/pkgs/development/interpreters/python/pypy/prebuilt.nix
index 7ac8037293ff..b9319a8232ae 100644
--- a/pkgs/development/interpreters/python/pypy/prebuilt.nix
+++ b/pkgs/development/interpreters/python/pypy/prebuilt.nix
@@ -6,7 +6,7 @@
 # Dependencies
 , bzip2
 , zlib
-, openssl_1_0_2
+, openssl
 , expat
 , libffi
 , ncurses
@@ -44,14 +44,22 @@ let
   deps = [
     bzip2
     zlib
-    openssl_1_0_2
+    openssl
     expat
-    libffi
+    libffi6
     ncurses
     tcl
     tk
   ];
 
+  libffi6 = libffi.overrideAttrs(oldAttrs: rec {
+    name = "libffi-3.2.1";
+    src = fetchurl {
+      url = "https://sourceware.org/pub/libffi/${name}.tar.gz";
+      sha256 = "0dya49bnhianl0r65m65xndz6ls2jn1xngyn72gd28ls3n7bnvnh";
+    };
+  });
+
 in with passthru; stdenv.mkDerivation {
   inherit pname version;
 
@@ -60,7 +68,7 @@ in with passthru; stdenv.mkDerivation {
     inherit sha256;
   };
 
-  buildInputs = [ which ];
+  nativeBuildInputs = [ which ];
 
   installPhase = ''
     mkdir -p $out/lib
