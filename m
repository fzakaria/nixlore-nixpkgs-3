From: "Tom Hall" <tahall256@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfire: init at 0.3.1
Date: Wed, 01 Jan 2020 00:48:52 +0000
Message-ID: <76759.patch.a66ba6d48656@nixpkgs.nixlore.dev>
In-Reply-To: <76759@nixpkgs.nixlore.dev>
References: <76759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76759/commits/a66ba6d48656b554dad2d045e73eb03ee842aca2
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/wayfire/default.nix       | 60 ++++++++++++++++
 .../window-managers/wayfire/wf-config.nix     | 39 ++++++++++
 .../window-managers/wayfire/wf-shell.nix      | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 4 files changed, 175 insertions(+)
 create mode 100644 pkgs/applications/window-managers/wayfire/default.nix
 create mode 100644 pkgs/applications/window-managers/wayfire/wf-config.nix
 create mode 100644 pkgs/applications/window-managers/wayfire/wf-shell.nix

diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
new file mode 100644
index 000000000000..c4a157cbf91d
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -0,0 +1,60 @@
+{ stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkgconfig
+, wayland
+, wlroots
+, wayland-protocols
+, cairo
+, libdrm
+, glm
+, libinput
+, libxkbcommon
+, libevdev
+, libjpeg
+, wf-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wayfire";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = pname;
+    rev = version;
+    sha256 = "0sgcna258f6ccnyg4fm1vwvi9fk88dv8m7jpka1npvkk7c0bjc51";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+  ];
+
+  buildInputs = [
+    wayland
+    wlroots
+    wayland-protocols
+    cairo
+    libdrm
+    glm
+    libinput
+    libxkbcommon
+    libjpeg
+    wf-config
+  ];
+
+  postInstall = ''
+    cp ../wayfire.ini.default $out/share/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "3D wayland compositor";
+    homepage = https://wayfire.org/;
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Thra11 ];
+  };
+}
diff --git a/pkgs/applications/window-managers/wayfire/wf-config.nix b/pkgs/applications/window-managers/wayfire/wf-config.nix
new file mode 100644
index 000000000000..fc0a52c2f99f
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/wf-config.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkgconfig
+, wlroots
+, libevdev
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wf-config";
+  version = "0.3";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = "wf-config";
+    rev = version;
+    sha256 = "100b78wvnb3qwd2lrhnh5d0llvn71lfjpkjryry5gbz5v20a63z7";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+  ];
+
+  buildInputs = [
+    wlroots
+    libevdev
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A library for managing configuration files, written for wayfire";
+    homepage = https://wayfire.org/;
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Thra11 ];
+  };
+}
diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
new file mode 100644
index 000000000000..e9bb3d343e21
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/wf-shell.nix
@@ -0,0 +1,72 @@
+{ stdenv
+, fetchFromGitHub
+, fetchFromGitLab
+, meson
+, ninja
+, pkgconfig
+, wayland
+, wayland-protocols
+, wf-config
+, gtkmm3
+, gobject-introspection
+, libpulseaudio
+, alsaLib
+, libjpeg
+, gtk-layer-shell
+}:
+
+let
+  # fetch submodule
+  libgnome-volume-control = fetchFromGitLab {
+    rev = "468022b708fc1a56154f3b0cc5af3b938fb3e9fb";
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "libgnome-volume-control";
+    sha256 = "01wrl875r52v7f12yrx3qdn2d2s3h2xz7jx1dswydypd9b6qss0d";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "wf-shell";
+  version = "0.3";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = pname;
+    rev = version;
+    sha256 = "0xgr5lgrhdab3qm24z0ws1b7xz1mhf6m1gxzgj5wpr4pc7iwc7lw";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    wf-config
+    gtkmm3
+    gobject-introspection
+    libpulseaudio
+    alsaLib
+    libjpeg
+    gtk-layer-shell
+  ];
+
+  postUnpack = ''
+    cp -r ${libgnome-volume-control}/* source/subprojects/gvc/
+  '';
+
+  postInstall = ''
+    cp ../wf-shell.ini.example $out/share/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A GTK3-based panel for wayfire";
+    homepage = https://wayfire.org/;
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Thra11 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2b7cce26b53..e6296afabac8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22090,6 +22090,10 @@ in
   way-cooler = throw ("way-cooler is abandoned by its author: " +
     "https://way-cooler.org/blog/2020/01/09/way-cooler-post-mortem.html");
 
+  wf-config = callPackage ../applications/window-managers/wayfire/wf-config.nix { };
+  wayfire = callPackage ../applications/window-managers/wayfire { };
+  wf-shell = callPackage ../applications/window-managers/wayfire/wf-shell.nix { };
+
   waypipe = callPackage ../applications/networking/remote/waypipe { };
 
   wayv = callPackage ../tools/X11/wayv {};
