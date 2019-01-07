From: "Jim Fowler" <fowler@math.osu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsvg: init at 0.1.4
Date: Mon, 07 Jan 2019 17:19:36 +0000
Message-ID: <53580.patch.8098c34fa4ff@nixpkgs.nixlore.dev>
In-Reply-To: <53580@nixpkgs.nixlore.dev>
References: <53580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53580/commits/8098c34fa4ff961eb89cf193b3f784be2411ea7e
X-GitHub-Login: kisonecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++++
 pkgs/development/libraries/libsvg/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/libsvg/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f72d02bcbfde..9dc8b14c56e6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2303,6 +2303,11 @@
     github = "kirelagin";
     name = "Kirill Elagin";
   };
+  kisonecat = {
+    email = "kisonecat@gmail.com";
+    github = "kisonecat";
+    name = "Jim Fowler";
+  };
   kkallio = {
     email = "tierpluspluslists@gmail.com";
     name = "Karn Kallio";
diff --git a/pkgs/development/libraries/libsvg/default.nix b/pkgs/development/libraries/libsvg/default.nix
new file mode 100644
index 000000000000..47e64e8d3d4f
--- /dev/null
+++ b/pkgs/development/libraries/libsvg/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, pkgconfig, libpng, libjpeg, libxml2 }:
+
+stdenv.mkDerivation rec {
+  name = "libsvg-${version}";
+  version = "0.1.4";
+
+  buildInputs = [ pkgconfig libpng libjpeg libxml2 ]; 
+
+  src = fetchurl {
+      url = "http://cairographics.org/snapshots/libsvg-0.1.4.tar.gz";
+      sha256 = "13xw0ka1wpzlpdzvds555rzwsf0g9pk1ns9q4fqp4sk75qlzjfsc";
+  };
+ 
+  meta = with stdenv.lib; {    
+    description = "A library for parsing SVG files";
+    homepage = http://cairographics.org/;
+    license = with licenses; [ lgpl2Plus mpl10 ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ kisonecat ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ac0b9ce6e16..8e0c45c12843 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11357,6 +11357,8 @@ in
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
 
+  libsvg = callPackage ../development/libraries/libsvg { };
+      
   libsvm = callPackage ../development/libraries/libsvm { };
 
   libtar = callPackage ../development/libraries/libtar { };
