From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/29] Add JDK 8. Update JDK 7.
Date: Mon, 16 Nov 2015 15:26:24 +0000
Message-ID: <11066.patch.d3f21f4a7699@nixpkgs.nixlore.dev>
In-Reply-To: <11066@nixpkgs.nixlore.dev>
References: <11066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11066/commits/d3f21f4a76990318201496072dfd26d71ccac56f
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/jdk/jdk7-solaris.nix            | 20 +++++-----
 .../compilers/jdk/jdk8-solaris.nix            | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +--
 3 files changed, 52 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/compilers/jdk/jdk8-solaris.nix

diff --git a/pkgs/development/compilers/jdk/jdk7-solaris.nix b/pkgs/development/compilers/jdk/jdk7-solaris.nix
index d7a1d2cb62d9..c0e3190e3fed 100644
--- a/pkgs/development/compilers/jdk/jdk7-solaris.nix
+++ b/pkgs/development/compilers/jdk/jdk7-solaris.nix
@@ -1,6 +1,6 @@
 { swingSupport ? false
 , stdenv
-, fetchurl
+, requireFile
 , unzip
 , xlibs ? null
 , installjdk ? true
@@ -21,19 +21,21 @@ let
     else
       abort "this JDK requires i686-solaris or x86_64 solaris";
 
-  update = "60";
+  update = "72";
 
-  build = "15";
+  build = "";
 
   # Find new versions at: http://jdk7.java.net/download.html
-  x86 = fetchurl {
-    url = http://www.java.net/download/jdk7u60/archive/b15/binaries/jdk-7u60-ea-bin-b15-solaris-i586-16_apr_2014.tar.gz;
-    md5 = "aa77eb47ce7a1bc5940eb141d99b0d58";
+  x86 = requireFile {
+    name   = "jdk-7u72-solaris-i586.tar.gz";
+    url    = http://www.oracle.com/technetwork/java/javase/downloads/jdk7-downloads-1880260.html;
+    sha256 = "a3eea6b8e6ba7196ff747001e5cef8f9efaa2c0c5b04dad7ec95476495f85b77";
   };
 
-  amd64 = fetchurl {
-    url = http://www.java.net/download/jdk7u60/archive/b15/binaries/jdk-7u60-ea-bin-b15-solaris-x64-16_apr_2014.tar.gz;
-    md5 = "c6b5370fed79bf0ebd445a22e8f7b846";
+  amd64 = requireFile {
+    name   = "jdk-7u72-solaris-x64.tar.gz";
+    url    = http://www.oracle.com/technetwork/java/javase/downloads/jdk7-downloads-1880260.html;
+    sha256 = "23fb42a8f9131b231d097b568521f8e05a4f57879a375010386e665e06d743dc";
   };
 
 in
diff --git a/pkgs/development/compilers/jdk/jdk8-solaris.nix b/pkgs/development/compilers/jdk/jdk8-solaris.nix
new file mode 100644
index 000000000000..53f81471f173
--- /dev/null
+++ b/pkgs/development/compilers/jdk/jdk8-solaris.nix
@@ -0,0 +1,38 @@
+{ stdenv
+, fetchurl
+, unzip
+}:
+
+let
+
+  update = "40";
+
+  build = "17";
+
+  # Find new versions at: https://jdk8.java.net/download.html
+  x64 = fetchurl {
+    url  = http://www.java.net/download/jdk8u40/archive/b17/binaries/jdk-8u40-ea-bin-b17-solaris-x64-02_dec_2014.tar.gz;
+    md5  = "ee360796cf6562e5d65d5750044d9420";
+  };
+
+in
+
+stdenv.mkDerivation {
+  name = "jdk-8u${update}b${build}";
+
+  src = x64;
+
+  buildInputs = [unzip];
+
+  installPhase = ''
+    # Remove junk
+    rm -f  *.zip
+    mkdir -p $out
+    cp -av * $out
+  '';
+
+  dontStrip = true;
+
+  meta.license = "unfree";
+  meta.platforms = stdenv.lib.platforms.illumos;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99b9498aec51..24dd98a49149 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4122,9 +4122,9 @@ let
     then pkgs.oraclejdk7distro true false
     else (callPackage ../development/compilers/jdk/jdk7-solaris.nix { });
 
-  oraclejdk7psu = pkgs.oraclejdk7psu_distro true false;
-
-  oraclejdk8 = pkgs.oraclejdk8distro true false;
+  oraclejdk8 = if !stdenv.isSunOS
+    then pkgs.oraclejdk8distro true false
+    else (callPackage ../development/compilers/jdk/jdk8-solaris.nix { });
 
   oraclejdk8psu = pkgs.oraclejdk8psu_distro true false;
 
