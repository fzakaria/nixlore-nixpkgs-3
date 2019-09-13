From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arc-theme: move to pkgs/data/themes
Date: Fri, 13 Sep 2019 13:32:23 +0000
Message-ID: <68662.patch.f93d1762ee27@nixpkgs.nixlore.dev>
In-Reply-To: <68662@nixpkgs.nixlore.dev>
References: <68662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68662/commits/f93d1762ee27a29f2aa6412fe45f0886ba3e7554
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/arc/default.nix | 52 ++++++++++++++++++++++++++++++++
 pkgs/misc/themes/arc/default.nix | 52 --------------------------------
 pkgs/top-level/all-packages.nix  |  4 +--
 3 files changed, 54 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/data/themes/arc/default.nix
 delete mode 100644 pkgs/misc/themes/arc/default.nix

diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
new file mode 100644
index 000000000000..dc54c1499fb9
--- /dev/null
+++ b/pkgs/data/themes/arc/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, fetchFromGitHub, sassc, autoreconfHook, pkgconfig, gtk3, gnome3
+, gtk-engine-murrine, optipng, inkscape }:
+
+stdenv.mkDerivation rec {
+  pname = "arc-theme";
+  version = "20190910";
+
+  src = fetchFromGitHub {
+    owner  = "arc-design";
+    repo   = pname;
+    rev    = version;
+    sha256 = "161kx9ii5ij1503nvhgn3pyqfj7cj03l1di2yf8kwwfczbi4mq3j";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkgconfig
+    sassc
+    optipng
+    inkscape
+    gtk3
+  ];
+
+  propagatedUserEnvPkgs = [
+    gnome3.gnome-themes-extra
+    gtk-engine-murrine
+  ];
+
+  enableParallelBuilding = true;
+
+  preBuild = ''
+    # Shut up inkscape's warnings about creating profile directory
+    export HOME="$NIX_BUILD_ROOT"
+  '';
+
+  configureFlags = [
+    "--with-gnome-shell=${stdenv.lib.versions.majorMinor gnome3.gnome-shell.version}"
+    "--disable-unity"
+  ];
+
+  postInstall = ''
+    install -Dm644 -t $out/share/doc/${pname} AUTHORS *.md
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Flat theme with transparent elements for GTK 3, GTK 2 and Gnome Shell";
+    homepage    = https://github.com/arc-design/arc-theme;
+    license     = licenses.gpl3;
+    maintainers = with maintainers; [ simonvandel romildo ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/themes/arc/default.nix b/pkgs/misc/themes/arc/default.nix
deleted file mode 100644
index dc54c1499fb9..000000000000
--- a/pkgs/misc/themes/arc/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ stdenv, fetchFromGitHub, sassc, autoreconfHook, pkgconfig, gtk3, gnome3
-, gtk-engine-murrine, optipng, inkscape }:
-
-stdenv.mkDerivation rec {
-  pname = "arc-theme";
-  version = "20190910";
-
-  src = fetchFromGitHub {
-    owner  = "arc-design";
-    repo   = pname;
-    rev    = version;
-    sha256 = "161kx9ii5ij1503nvhgn3pyqfj7cj03l1di2yf8kwwfczbi4mq3j";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkgconfig
-    sassc
-    optipng
-    inkscape
-    gtk3
-  ];
-
-  propagatedUserEnvPkgs = [
-    gnome3.gnome-themes-extra
-    gtk-engine-murrine
-  ];
-
-  enableParallelBuilding = true;
-
-  preBuild = ''
-    # Shut up inkscape's warnings about creating profile directory
-    export HOME="$NIX_BUILD_ROOT"
-  '';
-
-  configureFlags = [
-    "--with-gnome-shell=${stdenv.lib.versions.majorMinor gnome3.gnome-shell.version}"
-    "--disable-unity"
-  ];
-
-  postInstall = ''
-    install -Dm644 -t $out/share/doc/${pname} AUTHORS *.md
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Flat theme with transparent elements for GTK 3, GTK 2 and Gnome Shell";
-    homepage    = https://github.com/arc-design/arc-theme;
-    license     = licenses.gpl3;
-    maintainers = with maintainers; [ simonvandel romildo ];
-    platforms   = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 406b42f498de..08c26bef360d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -966,8 +966,6 @@ in
     novacomd = callPackage ../development/mobile/webos/novacomd.nix { };
   };
 
-  arc-theme = callPackage ../misc/themes/arc { };
-
   arc-kde-theme = callPackage ../misc/themes/arc-kde { };
 
   adapta-gtk-theme = callPackage ../misc/themes/adapta { };
@@ -16549,6 +16547,8 @@ in
 
   arc-icon-theme = callPackage ../data/icons/arc-icon-theme { };
 
+  arc-theme = callPackage ../data/themes/arc { };
+
   arkpandora_ttf = callPackage ../data/fonts/arkpandora { };
 
   aurulent-sans = callPackage ../data/fonts/aurulent-sans { };
