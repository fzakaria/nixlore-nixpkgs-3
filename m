From: "PkmX" <pkmx.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add package 'ibus-chewing'.
Date: Sun, 09 Feb 2014 04:38:51 +0000
Message-ID: <1713.patch.93d18487e3e2@nixpkgs.nixlore.dev>
In-Reply-To: <1713@nixpkgs.nixlore.dev>
References: <1713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1713/commits/93d18487e3e2ed3119ef1e706b97781cfde9e3ab
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/ibus-chewing/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 +++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/libraries/ibus-chewing/default.nix

diff --git a/pkgs/development/libraries/ibus-chewing/default.nix b/pkgs/development/libraries/ibus-chewing/default.nix
new file mode 100644
index 000000000000..ec36bf0bb7cd
--- /dev/null
+++ b/pkgs/development/libraries/ibus-chewing/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchurl, cmake, pkgconfig
+, ibus, libchewing, x11, gtk, gob2, gconf, gettext
+, libxcb, libpthreadstubs, libXdmcp
+, libXtst, libXi, libXfixes }:
+
+let
+  pkgname = "ibus-chewing";
+  version = "1.4.7";
+
+in stdenv.mkDerivation {
+  name = "${pkgname}-${version}";
+
+  src = fetchurl {
+    url = "http://ibus.googlecode.com/files/${pkgname}-${version}-Source.tar.gz";
+    sha1 = "9e2a9792db374be2575f5dd6998755a699d9011d";
+  };
+
+  buildInputs = [
+    cmake
+    pkgconfig
+    x11
+    gtk
+    gob2
+    gconf
+    gettext
+    libxcb
+    libpthreadstubs
+    libXdmcp
+    libXtst
+    libXi
+    libXfixes
+    ibus
+    libchewing
+  ];
+
+  postBuild = ''make translations'';
+  preInstall = ''sed -i -e "s!/etc!$out/etc!g" cmake_install.cmake'';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cde3cb9f5ef8..8c2f53434f20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1167,6 +1167,11 @@ let
 
   iasl = callPackage ../development/compilers/iasl { };
 
+  ibus_chewing = callPackage ../development/libraries/ibus-chewing {
+    inherit (xlibs);
+    gconf = gnome.GConf;
+  };
+
   icecast = callPackage ../servers/icecast { };
 
   icoutils = callPackage ../tools/graphics/icoutils { };
