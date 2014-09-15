From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added mudlet-2.0
Date: Mon, 15 Sep 2014 07:42:51 +0000
Message-ID: <4089.patch.189be872034c@nixpkgs.nixlore.dev>
In-Reply-To: <4089@nixpkgs.nixlore.dev>
References: <4089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4089/commits/189be872034c2300e75dee77a3884723f687d382
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix   | 32 ++++++++++++++++++++++++++++++++
 pkgs/games/mudlet/libs.patch    | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/games/mudlet/default.nix
 create mode 100644 pkgs/games/mudlet/libs.patch

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
new file mode 100644
index 000000000000..515c61b4c383
--- /dev/null
+++ b/pkgs/games/mudlet/default.nix
@@ -0,0 +1,32 @@
+{ fetchurl, pkgs, stdenv, qt5, yajl, gl117, zziplib, quazip, zlib, zip, lua5_1, hunspell, boost, libzip }:
+
+stdenv.mkDerivation rec {
+  name = "mudlet-2.0";
+
+  src = fetchurl {
+    url = "http://sourceforge.net/code-snapshots/git/m/mu/mudlet/code.git/mudlet-code-f30a55f176c853d1b4ef9f0da8069213f27eaa57.zip";
+    sha256 = "d4246b095bf07c3029653e6330078a6f2eddcdbe3267a43b0f4a95c94251be07";
+  };
+
+  buildInputs = [ pkgs.unzip qt5 lua5_1 boost hunspell libzip yajl gl117 quazip zziplib ];
+
+  configurePhase = "cd src && qmake";
+
+  installPhase = let
+    bin_dir = "$out/bin";
+  in ''
+    mkdir -pv $out;
+    mkdir -pv ${bin_dir};
+    cp mudlet ${bin_dir};
+    cp -r mudlet-lua ${bin_dir};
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
index 000000000000..fbba67d3378e
--- /dev/null
+++ b/pkgs/games/mudlet/libs.patch
@@ -0,0 +1,20 @@
+--- a/src/src.pro	2014-09-11 12:13:50.959338542 +0400
++++ b/src/src.pro	2014-09-15 10:56:20.189594118 +0400
+@@ -6,7 +6,7 @@
+ QT += network opengl uitools multimedia
+ DEPENDPATH += .
+ INCLUDEPATH += .
+-LIBLUA = -llua5.1
++LIBLUA = -llua
+ #!exists(/usr/lib/x86_64-linux-gnu/liblua5.1.a):LIBLUA = -llua
+ 
+ # automatically link to LuaJIT if it exists
+@@ -14,7 +14,7 @@
+ 
+ unix:LIBS += -lpcre \
+     $$LIBLUA \
+-    -lhunspell \
++    -lhunspell-1.3 \
+     -L/usr/local/lib/ \
+     -lyajl \
+     -lGLU \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7db39e854201..d9f87653d72c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5939,6 +5939,8 @@ let
     texinfo = texinfo4;
   };
 
+  mudlet = callPackage ../games/mudlet { };
+
   muparser = callPackage ../development/libraries/muparser { };
 
   mygpoclient = callPackage ../development/python-modules/mygpoclient { };
