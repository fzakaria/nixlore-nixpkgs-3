From: "Sage Raflik" <neonfuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] eureka-editor: Moved to pkgs/applications/misc
Date: Sat, 28 Jul 2018 07:53:09 +0000
Message-ID: <44171.patch.b46618115c6c@nixpkgs.nixlore.dev>
In-Reply-To: <44171@nixpkgs.nixlore.dev>
References: <44171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44171/commits/b46618115c6c785eeb160ead31d1d0b8443e2e9a
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/eureka-editor/default.nix            | 39 +++++++++++++++++++
 pkgs/games/eureka-editor/default.nix          | 39 -------------------
 2 files changed, 39 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/applications/misc/eureka-editor/default.nix
 delete mode 100644 pkgs/games/eureka-editor/default.nix

diff --git a/pkgs/applications/misc/eureka-editor/default.nix b/pkgs/applications/misc/eureka-editor/default.nix
new file mode 100644
index 000000000000..b8bd0a59bea2
--- /dev/null
+++ b/pkgs/applications/misc/eureka-editor/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchzip, fltk, zlib, xdg_utils, xorg, libjpeg, libGL }:
+
+stdenv.mkDerivation rec {
+  name = "eureka-editor-${version}";
+  version = "1.21";
+  shortver = "121";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/eureka-editor/Eureka/${version}/eureka-${shortver}-source.tar.gz";
+    sha256 = "0fpj13aq4wh3f7473cdc5jkf1c71jiiqmjc0ihqa0nm3hic1d4yv";
+  };
+
+  buildInputs = [ fltk zlib xdg_utils libjpeg xorg.libXinerama libGL ];
+
+  enableParallelBuilding = true;
+
+  preBuild = ''
+    substituteInPlace src/main.cc \
+      --replace /usr/local $out
+    substituteInPlace Makefile \
+      --replace /usr/local $out \
+      --replace "-o root " ""
+  '';
+
+  preInstall = ''
+    mkdir -p $out/bin $out/share/applications $out/share/icons $out/man/man6
+    cp misc/eureka.desktop $out/share/applications
+    cp misc/eureka.ico $out/share/icons
+    cp misc/eureka.6 $out/man/man6
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://eureka-editor.sourceforge.net;
+    description = "A map editor for the classic DOOM games, and a few related games such as Heretic and Hexen";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ neonfuz ];
+  };
+}
diff --git a/pkgs/games/eureka-editor/default.nix b/pkgs/games/eureka-editor/default.nix
deleted file mode 100644
index b8bd0a59bea2..000000000000
--- a/pkgs/games/eureka-editor/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchzip, fltk, zlib, xdg_utils, xorg, libjpeg, libGL }:
-
-stdenv.mkDerivation rec {
-  name = "eureka-editor-${version}";
-  version = "1.21";
-  shortver = "121";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/eureka-editor/Eureka/${version}/eureka-${shortver}-source.tar.gz";
-    sha256 = "0fpj13aq4wh3f7473cdc5jkf1c71jiiqmjc0ihqa0nm3hic1d4yv";
-  };
-
-  buildInputs = [ fltk zlib xdg_utils libjpeg xorg.libXinerama libGL ];
-
-  enableParallelBuilding = true;
-
-  preBuild = ''
-    substituteInPlace src/main.cc \
-      --replace /usr/local $out
-    substituteInPlace Makefile \
-      --replace /usr/local $out \
-      --replace "-o root " ""
-  '';
-
-  preInstall = ''
-    mkdir -p $out/bin $out/share/applications $out/share/icons $out/man/man6
-    cp misc/eureka.desktop $out/share/applications
-    cp misc/eureka.ico $out/share/icons
-    cp misc/eureka.6 $out/man/man6
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = http://eureka-editor.sourceforge.net;
-    description = "A map editor for the classic DOOM games, and a few related games such as Heretic and Hexen";
-    license = licenses.gpl2;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ neonfuz ];
-  };
-}
