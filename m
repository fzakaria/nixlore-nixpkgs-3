From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/29] Add Oracle JDK 7 for Illumos
Date: Mon, 16 Nov 2015 15:26:17 +0000
Message-ID: <11066.patch.69c1034f151f@nixpkgs.nixlore.dev>
In-Reply-To: <11066@nixpkgs.nixlore.dev>
References: <11066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11066/commits/69c1034f151fd08e943ee1d2d6ce1d37a78dd5e2
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/jdk/jdk7-solaris.nix            | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 +-
 2 files changed, 83 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/jdk/jdk7-solaris.nix

diff --git a/pkgs/development/compilers/jdk/jdk7-solaris.nix b/pkgs/development/compilers/jdk/jdk7-solaris.nix
new file mode 100644
index 000000000000..d7a1d2cb62d9
--- /dev/null
+++ b/pkgs/development/compilers/jdk/jdk7-solaris.nix
@@ -0,0 +1,77 @@
+{ swingSupport ? false
+, stdenv
+, fetchurl
+, unzip
+, xlibs ? null
+, installjdk ? true
+}:
+
+assert swingSupport -> xlibs != null;
+
+let
+
+  /**
+   * The JRE libraries are in directories that depend on the CPU.
+   */
+  architecture =
+    if stdenv.system == "i686-solaris" then
+      "i386"
+    else if stdenv.system == "x86_64-solaris" then
+      "amd64"
+    else
+      abort "this JDK requires i686-solaris or x86_64 solaris";
+
+  update = "60";
+
+  build = "15";
+
+  # Find new versions at: http://jdk7.java.net/download.html
+  x86 = fetchurl {
+    url = http://www.java.net/download/jdk7u60/archive/b15/binaries/jdk-7u60-ea-bin-b15-solaris-i586-16_apr_2014.tar.gz;
+    md5 = "aa77eb47ce7a1bc5940eb141d99b0d58";
+  };
+
+  amd64 = fetchurl {
+    url = http://www.java.net/download/jdk7u60/archive/b15/binaries/jdk-7u60-ea-bin-b15-solaris-x64-16_apr_2014.tar.gz;
+    md5 = "c6b5370fed79bf0ebd445a22e8f7b846";
+  };
+
+in
+
+stdenv.mkDerivation {
+  name = "j${if installjdk then "dk" else "re"}-7u${update}b${build}";
+
+  srcs = [x86] ++ stdenv.lib.optional (stdenv.system == "x86_64-solaris") amd64;
+
+  /**
+   * If jdk5 is added, make sure to use the original construct script.
+   * This copy removes references to kinit, klist, ktab, which seem to be
+   * gone in jdk6.
+   */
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
+  /**
+   * libXt is only needed on amd64
+   */
+  libraries =
+    [stdenv.gcc.libc] ++
+    (if swingSupport then [xlibs.libX11 xlibs.libXext xlibs.libXtst xlibs.libXi xlibs.libXp xlibs.libXt] else []);
+
+  inherit swingSupport architecture;
+  libX11 = (if swingSupport then xlibs.libX11 else null);
+
+  mozillaPlugin = if installjdk then "/jre/lib/${architecture}/plugins" else "/lib/${architecture}/plugins";
+
+  meta.license = "unfree";
+  meta.platforms = stdenv.lib.platforms.illumos;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ad7bd0db72d..99b9498aec51 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4114,9 +4114,13 @@ let
   jdk = if stdenv.isDarwin then jdk7 else jdk8;
   jre = if stdenv.isDarwin then jre7 else jre8;
 
-  oraclejdk = pkgs.jdkdistro true false;
+  oraclejdk = if !stdenv.isSunOS
+    then pkgs.jdkdistro true false
+    else pkgs.oraclejdk7;
 
-  oraclejdk7 = pkgs.oraclejdk7distro true false;
+  oraclejdk7 = if !stdenv.isSunOS
+    then pkgs.oraclejdk7distro true false
+    else (callPackage ../development/compilers/jdk/jdk7-solaris.nix { });
 
   oraclejdk7psu = pkgs.oraclejdk7psu_distro true false;
 
