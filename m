From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-desktop: added version 1.6.0
Date: Tue, 08 Jan 2019 09:54:19 +0000
Message-ID: <53637.patch.678f590cae19@nixpkgs.nixlore.dev>
In-Reply-To: <53637@nixpkgs.nixlore.dev>
References: <53637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53637/commits/678f590cae19d98fde557f0e1595b8daa57867a0
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../github-desktop/default.nix                | 78 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 85 insertions(+)
 create mode 100644 pkgs/applications/version-management/github-desktop/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c76210d86a46..3edb65f89194 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1650,6 +1650,11 @@
     github = "Gerschtli";
     name = "Tobias Happ";
   };
+  ghuntley = {
+    email = "ghuntley@ghuntley.com";
+    github = "ghuntley";
+    name = "Geoffrey Huntley";
+  };
   gilligan = {
     email = "tobias.pflug@gmail.com";
     github = "gilligan";
diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
new file mode 100644
index 000000000000..4925166a5f26
--- /dev/null
+++ b/pkgs/applications/version-management/github-desktop/default.nix
@@ -0,0 +1,78 @@
+{ stdenv, autoPatchelfHook, alsaLib, atk, cairo, cups, dbus, dpkg
+, expat, fontconfig, freetype, fetchurl, gnome3, gdk_pixbuf
+, glib, gtk2, gtk3, libpulseaudio, makeWrapper, nspr, nss, pango
+, udev, xorg
+}:
+
+let
+  version = "1.6.0";
+
+  deps = [
+    alsaLib
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gnome3.GConf
+    gdk_pixbuf
+    glib
+    gtk2
+    gtk3
+    libpulseaudio
+    nspr
+    nss
+    pango
+    stdenv.cc.cc
+    udev
+    xorg.libX11
+    xorg.libxcb
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXScrnSaver
+    xorg.libXtst
+  ];
+
+in
+
+stdenv.mkDerivation {
+  name = "github-desktop-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/shiftkey/desktop/releases/download/release-${version}-linux1/GitHubDesktop-linux-${version}-linux1.deb";
+    sha256 = "08wi0y98smi1p9cmjifkj5ivswbqk2b3wm9jwy7b00djqc9lxgc8";
+  };
+
+  dontBuild = true;
+  buildInputs = [ dpkg ];
+  nativeBuildInputs = [ autoPatchelfHook ];
+ 
+  unpackPhase = ''
+    dpkg -x $src .
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r ./opt/GitHub\ Desktop $out
+  '';
+
+  runtimeDependencies = [
+    gnome3.gtk
+  ];
+
+  meta = {
+    description = "Desktop client for GitHub";
+    homepage = "https://github.com/desktop/desktop/issues/1525";
+    license = stdenv.lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ stdenv.lib.maintainers.ghuntley ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a7a1901e50d..2a7b8b00b44a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2885,6 +2885,8 @@ in
 
   ggobi = callPackage ../tools/graphics/ggobi { };
 
+  github-desktop = callPackage ../applications/version-management/github-desktop { };
+
   gibo = callPackage ../tools/misc/gibo { };
 
   gifsicle = callPackage ../tools/graphics/gifsicle { };
