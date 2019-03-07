From: =?utf-8?q?Jakub_Fi=C5=A1er?= <jakub@ufiseru.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add Datovka and libisds, add maintainer cptMikky
Date: Thu, 07 Mar 2019 17:05:35 +0000
Message-ID: <57031.patch.02e78ffd66d7@nixpkgs.nixlore.dev>
In-Reply-To: <57031@nixpkgs.nixlore.dev>
References: <57031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57031/commits/02e78ffd66d76cab9234b7ffb9ead9aefcd0ad88
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  7 ++++-
 .../networking/datovka/default.nix            | 24 +++++++++++++++++
 .../development/libraries/libisds/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 4 files changed, 60 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/datovka/default.nix
 create mode 100644 pkgs/development/libraries/libisds/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 752e2ae67b30..8e891d427c43 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1006,7 +1006,12 @@
     github = "cpages";
     name = "Carles Pagès";
   };
-  cransom = {
+  cptMikky = {
+    email = "kuba@ufiseru.cz";
+    github = "cptMikky";
+    name = "Jakub Fišer";
+  };
+   cransom = {
     email = "cransom@hubns.net";
     github = "cransom";
     name = "Casey Ransom";
diff --git a/pkgs/applications/networking/datovka/default.nix b/pkgs/applications/networking/datovka/default.nix
new file mode 100644
index 000000000000..6e7924210095
--- /dev/null
+++ b/pkgs/applications/networking/datovka/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, libxml2, libisds, qmake, qtbase, qtsvg}:
+
+stdenv.mkDerivation rec {
+  name = "datovka-${version}";
+  version = "4.12.0";
+
+  src = fetchurl {
+    url = "https://secure.nic.cz/files/datove_schranky/${version}/${name}.tar.xz";
+    sha256 = "1dcs6yk7dflk1dxxbn5hjgc008bpgiqfcgy0cj0fxnpdn0i7za57";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ libxml2 ];
+  buildInputs = [ libisds qmake qtbase qtsvg ];
+
+  meta = with stdenv.lib; {
+    description = "Client application for operating Czech government-provided Databox infomation system";
+    homepage = "https://www.datovka.cz";
+    license = licenses.lgpl3;
+    maintainers = [ maintainers.cptMikky ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/libisds/default.nix b/pkgs/development/libraries/libisds/default.nix
new file mode 100644
index 000000000000..d3ea600d926d
--- /dev/null
+++ b/pkgs/development/libraries/libisds/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, expat, gpgme, libgcrypt, libxml2 }:
+
+stdenv.mkDerivation rec {
+  name = "libisds-${version}";
+  version = "0.10.8";
+
+
+
+  src = fetchurl {
+    url = "http://xpisar.wz.cz/libisds/dist/${name}.tar.xz";
+    sha256 = "1av6i7acqrsl054mm6hbz20qcnbmxmzbax942c31576f00vwcqbq";
+  };
+
+  enableParallelBuilding = true;
+
+  buildInputs = [ expat gpgme libgcrypt ];
+  propagatedBuildInputs = [ libxml2 ];
+
+  meta = with stdenv.lib; {
+    description = "Client library for accessing SOAP services of Czech government-provided Databox infomation system";
+    homepage = "https://xpisar.wz.cz/libisds";
+    license = licenses.lgpl3;
+    maintainers = [ maintainers.cptMikky ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9411049e940..38aa2f56bb1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -683,6 +683,8 @@ in
 
   cozy = callPackage ../applications/audio/cozy-audiobooks { };
 
+  datovka = libsForQt5.callPackage ../applications/networking/datovka { };
+
   deskew = callPackage ../applications/graphics/deskew { };
 
   detect-secrets = python3Packages.callPackage ../development/tools/detect-secrets { };
@@ -3984,6 +3986,8 @@ in
 
   libircclient = callPackage ../development/libraries/libircclient { };
 
+  libisds = callPackage ../development/libraries/libisds { };
+
   libite = callPackage ../development/libraries/libite { };
 
   liblangtag = callPackage ../development/libraries/liblangtag {
