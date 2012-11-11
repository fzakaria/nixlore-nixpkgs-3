From: "Malcolm" <mmatalka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adding Erlang R15B02
Date: Sun, 11 Nov 2012 15:36:21 +0000
Message-ID: <184.patch.308af89e14e1@nixpkgs.nixlore.dev>
In-Reply-To: <184@nixpkgs.nixlore.dev>
References: <184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184/commits/308af89e14e150c74838ce3c4e06a59c1088aeba
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/erlang/R15B01.nix            | 28 +++++++++++++++++++
 .../interpreters/erlang/default.nix           |  4 +--
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 32 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/interpreters/erlang/R15B01.nix

diff --git a/pkgs/development/interpreters/erlang/R15B01.nix b/pkgs/development/interpreters/erlang/R15B01.nix
new file mode 100644
index 000000000000..18cfeca63294
--- /dev/null
+++ b/pkgs/development/interpreters/erlang/R15B01.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, perl, gnum4, ncurses, openssl
+, wxSupport ? false, mesa ? null, wxGTK ? null, xlibs ? null }:
+
+assert wxSupport -> mesa != null && wxGTK != null && xlibs != null;
+
+let version = "R15B01"; in
+
+stdenv.mkDerivation {
+  name = "erlang-" + version;
+  
+  src = fetchurl {
+    url = "http://www.erlang.org/download/otp_src_" + version + ".tar.gz";
+    sha256 = "1pmb3hk51p6dwsspxx40qs7gjfyhxjjc3290qk6w1wwa6bkpskzr";
+  };
+  
+  buildInputs = 
+    [ perl gnum4 ncurses openssl
+    ] ++ stdenv.lib.optional wxSupport [ mesa wxGTK xlibs.libX11 ];
+  
+  patchPhase = '' sed -i "s@/bin/rm@rm@" lib/odbc/configure erts/configure '';
+  
+  preConfigure = ''
+    export HOME=$PWD/../
+    sed -e s@/bin/pwd@pwd@g -i otp_build
+  '';
+  
+  configureFlags = "--with-ssl=${openssl}";
+}
diff --git a/pkgs/development/interpreters/erlang/default.nix b/pkgs/development/interpreters/erlang/default.nix
index 18cfeca63294..50d818e1bb1a 100644
--- a/pkgs/development/interpreters/erlang/default.nix
+++ b/pkgs/development/interpreters/erlang/default.nix
@@ -3,14 +3,14 @@
 
 assert wxSupport -> mesa != null && wxGTK != null && xlibs != null;
 
-let version = "R15B01"; in
+let version = "R15B02"; in
 
 stdenv.mkDerivation {
   name = "erlang-" + version;
   
   src = fetchurl {
     url = "http://www.erlang.org/download/otp_src_" + version + ".tar.gz";
-    sha256 = "1pmb3hk51p6dwsspxx40qs7gjfyhxjjc3290qk6w1wwa6bkpskzr";
+    sha256 = "03eb0bd640916666ff83df1330912225fbf555e0c8cf58bb35d8307a314f1158";
   };
   
   buildInputs = 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77f7e77dfe1c..416aff519e40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2737,6 +2737,8 @@ let
 
   erlang = callPackage ../development/interpreters/erlang { };
 
+  erlangR15B01 = callPackage ../development/interpreters/erlang/R15B01.nix { };
+
   erlangR14B04 = callPackage ../development/interpreters/erlang/R14B04.nix { };
 
   groovy = callPackage ../development/interpreters/groovy { };
