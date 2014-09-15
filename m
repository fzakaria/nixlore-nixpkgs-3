From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Added mudlet-3.1
Date: Mon, 15 Sep 2014 13:42:56 +0000
Message-ID: <4095.patch.9078740e7f04@nixpkgs.nixlore.dev>
In-Reply-To: <4095@nixpkgs.nixlore.dev>
References: <4095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4095/commits/9078740e7f04a6dffd731563e93a40b9132b97ce
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix   | 32 ++++++++++++++++++++++++++++++++
 pkgs/games/mudlet/libs.patch    | 13 +++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/games/mudlet/default.nix
 create mode 100644 pkgs/games/mudlet/libs.patch

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
new file mode 100644
index 000000000000..283f29b4ee10
--- /dev/null
+++ b/pkgs/games/mudlet/default.nix
@@ -0,0 +1,32 @@
+{ fetchurl, pkgs, stdenv, qt5, yajl, libzip, hunspell, lua5_1, boost }:
+
+stdenv.mkDerivation rec {
+  name = "mudlet-${version}";
+  version = "3.1";
+
+  src = fetchurl {
+    url = "https://github.com/Mudlet/Mudlet/archive/release_31.zip";
+    sha256 = "43cb70e5e559cb265440cd0e68e659ab102a3ebf98b9eb2061b6685e04a6449c";
+  };
+
+  buildInputs = [ pkgs.unzip qt5 lua5_1 hunspell libzip yajl boost ];
+
+  configurePhase = "cd src && qmake";
+
+  installPhase = ''
+    mkdir -pv $out
+    mkdir -pv $out/bin
+    cp mudlet $out
+    cp -r mudlet-lua $out
+    ln -s $out/mudlet $out/bin/mudlet
+  '';
+
+  patches = [ ./libs.patch ];
+
+  meta = {
+    description = "Crossplatform mud client";
+    homepage = http://mudlet.org/;
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.free;
+  };
+}
diff --git a/pkgs/games/mudlet/libs.patch b/pkgs/games/mudlet/libs.patch
new file mode 100644
index 000000000000..3943c16e0eab
--- /dev/null
+++ b/pkgs/games/mudlet/libs.patch
@@ -0,0 +1,13 @@
+--- a/src/src.pro	2014-09-05 12:51:09.000000000 +0400
++++ b/src/src.pro	2014-09-15 16:54:34.812560065 +0400
+@@ -85,8 +85,8 @@
+ # Again according to FHS /usr/local/share/games is the corresponding place for locally built games documentation:
+     isEmpty( DOCDIR ) DOCDIR = $${DATAROOTDIR}/doc/mudlet
+     LIBS += -lpcre \
+-        -llua5.1 \
+-        -lhunspell \
++        -llua \
++        -lhunspell-1.3 \
+         -L/usr/local/lib/ \
+         -lyajl \
+         -lGLU \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f223974586d9..ae64c3613e23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9579,6 +9579,8 @@ let
 
   mrxvt = callPackage ../applications/misc/mrxvt { };
 
+  mudlet = callPackage ../games/mudlet { };
+
   multisync = callPackage ../applications/misc/multisync {
     inherit (gnome) ORBit2 libbonobo libgnomeui GConf;
   };
