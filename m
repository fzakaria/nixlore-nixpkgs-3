From: "Andreas Baldeau" <andreas@baldeau.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added libuecc, ecdsautils and fastd packages.
Date: Sun, 03 May 2015 12:58:52 +0000
Message-ID: <7673.patch.c67c663c88ee@nixpkgs.nixlore.dev>
In-Reply-To: <7673@nixpkgs.nixlore.dev>
References: <7673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7673/commits/c67c663c88eedc8728056870279d36b946cce8d0
X-GitHub-Login: baldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libuecc/default.nix | 33 +++++++++++++++++++
 pkgs/tools/networking/fastd/default.nix       | 33 +++++++++++++++++++
 pkgs/tools/security/ecdsautils/default.nix    | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++++
 4 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/libraries/libuecc/default.nix
 create mode 100644 pkgs/tools/networking/fastd/default.nix
 create mode 100644 pkgs/tools/security/ecdsautils/default.nix

diff --git a/pkgs/development/libraries/libuecc/default.nix b/pkgs/development/libraries/libuecc/default.nix
new file mode 100644
index 000000000000..31010becc523
--- /dev/null
+++ b/pkgs/development/libraries/libuecc/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit, pkgs }:
+
+stdenv.mkDerivation rec {
+  version = "v5";
+  name = "libuecc-${version}";
+
+  src = fetchgit {
+    url = "git://git.universe-factory.net/libuecc";
+    rev = "refs/tags/${version}";
+    sha256 = "1dac165cfd7e4ebe38fca6da256e3816a21f0c2dbe2f515ddb185f76687dabd5";
+  };
+
+  buildInputs = [];
+
+  nativeBuildInputs = [ pkgs.cmake pkgs.pkgconfig pkgs.doxygen ];
+
+  buildPhase = ''
+    cmake -D CMAKE_BUILD_TYPE=RELEASE .
+    make
+  '';
+
+  installPhase = ''
+    make install
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Very small Elliptic Curve Cryptography library";
+    license = stdenv.lib.licenses.bsd2;
+    homepage = "http://git.universe-factory.net/libuecc/";
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ maintainers.abaldeau ];
+  };
+}
diff --git a/pkgs/tools/networking/fastd/default.nix b/pkgs/tools/networking/fastd/default.nix
new file mode 100644
index 000000000000..102a02e8c4d6
--- /dev/null
+++ b/pkgs/tools/networking/fastd/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit, pkgs }:
+
+stdenv.mkDerivation rec {
+  version = "v17";
+  name = "fastd-${version}";
+
+  src = fetchgit {
+    url = "git://git.universe-factory.net/fastd";
+    rev = "refs/tags/${version}";
+    sha256 = "5e07b1d20e97897fde646fee994e186966685e5bbaf8edf09feb2fd06ffbeaf6";
+  };
+
+  buildInputs = [ pkgs.libsodium pkgs.libcap pkgs.libuecc pkgs.json_c ];
+
+  nativeBuildInputs = [ pkgs.cmake pkgs.bison pkgs.pkgconfig pkgs.doxygen ];
+
+  buildPhase = ''
+    cmake -D CMAKE_BUILD_TYPE=RELEASE -D ENABLE_SYSTEMD=ON -D ENABLE_LTO=ON .
+    make
+  '';
+
+  installPhase = ''
+    make install
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Fast and Secure Tunneling Daemon";
+    license = stdenv.lib.licenses.bsd2;
+    homepage = "https://projects.universe-factory.net/projects/fastd/wiki";
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ maintainers.abaldeau ];
+  };
+}
diff --git a/pkgs/tools/security/ecdsautils/default.nix b/pkgs/tools/security/ecdsautils/default.nix
new file mode 100644
index 000000000000..add527aa5c4e
--- /dev/null
+++ b/pkgs/tools/security/ecdsautils/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit, pkgs }:
+
+stdenv.mkDerivation rec {
+  version = "v0.3.2";
+  name = "ecdsautils-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/tcatm/ecdsautils.git";
+    rev = "refs/tags/${version}";
+    sha256 = "a1d14e4333a7bd13030c1fb36e462fa32afbf1765f976b913d0ca64432da2014";
+  };
+
+  buildInputs = [ pkgs.libuecc ];
+
+  nativeBuildInputs = [ pkgs.cmake pkgs.pkgconfig pkgs.doxygen ];
+
+  buildPhase = ''
+    cmake -D CMAKE_BUILD_TYPE=RELEASE .
+    make
+  '';
+
+  installPhase = ''
+    make install
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Tiny collection of programs used for ECDSA (keygen, sign, verify)";
+    license = stdenv.lib.licenses.bsd2;
+    homepage = "https://github.com/tcatm/ecdsautils";
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ maintainers.abaldeau ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c75a8730a149..0ff2128a73d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -800,6 +800,8 @@ let
     linuxHeaders = linuxHeaders_3_14;
   };
 
+  ecdsautils = callPackage ../tools/security/ecdsautils { };
+
   eggdrop = callPackage ../tools/networking/eggdrop { };
 
   enca = callPackage ../tools/text/enca { };
@@ -1325,6 +1327,8 @@ let
 
   fakechroot = callPackage ../tools/system/fakechroot { };
 
+  fastd = callPackage ../tools/networking/fastd { };
+
   fatsort = callPackage ../tools/filesystems/fatsort { };
 
   fcitx = callPackage ../tools/inputmethods/fcitx { };
@@ -6920,6 +6924,8 @@ let
 
   libu2f-host = callPackage ../development/libraries/libu2f-host { };
 
+  libuecc = callPackage ../development/libraries/libuecc { };
+
   libunistring = callPackage ../development/libraries/libunistring { };
 
   libupnp = callPackage ../development/libraries/pupnp { };
