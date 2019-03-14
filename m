From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] phosh: init at unstable-2019-02-22
Date: Thu, 14 Mar 2019 01:00:55 +0000
Message-ID: <57614.patch.2d761c2f7644@nixpkgs.nixlore.dev>
In-Reply-To: <57614@nixpkgs.nixlore.dev>
References: <57614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57614/commits/2d761c2f7644602f1650380e15f38ea32500b7cd
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/phosh/default.nix         | 99 +++++++++++++++++++
 .../window-managers/phosh/fix-paths.patch     | 10 ++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 111 insertions(+)
 create mode 100644 pkgs/applications/window-managers/phosh/default.nix
 create mode 100644 pkgs/applications/window-managers/phosh/fix-paths.patch

diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
new file mode 100644
index 000000000000..cf813225cc7e
--- /dev/null
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -0,0 +1,99 @@
+{ stdenv
+, fetchFromGitLab
+, substituteAll
+, meson
+, ninja
+, pkgconfig
+, wrapGAppsHook
+, libhandy
+, pulseaudio
+, glib
+, gtk3
+, gnome3
+, gcr
+, pam
+, upower
+, wayland
+, wlroots
+, dbus
+, xvfb_run
+}:
+
+let
+  gvc = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "libgnome-volume-control";
+    rev = "ae1a34aafce7026b8c0f65a43c9192d756fe1057";
+    sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
+  };
+in stdenv.mkDerivation rec {
+  pname = "phosh";
+  version = "unstable-2019-03-23";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = pname;
+    rev = "cdcb8732ae519a504dd1e562e5c3d80dce4c258a";
+    sha256 = "0zjily3gn8raz3r2g1s41d9vjprjk7jg1vravi729vha8bcxc686";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      rootston = "${wlroots.bin}/bin/rootston";
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    libhandy
+    pulseaudio
+    glib
+    gcr
+    gnome3.gnome-desktop
+    gtk3
+    pam
+    upower
+    wayland
+  ];
+
+  checkInputs = [
+    dbus
+    xvfb_run
+  ];
+
+  doCheck = true;
+
+  postUnpack = ''
+    rmdir $sourceRoot/subprojects/gvc
+    ln -s ${gvc} $sourceRoot/subprojects/gvc
+  '';
+
+  checkPhase = ''
+    export NO_AT_BRIDGE=1
+    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+      --config-file=${dbus.daemon}/share/dbus-1/session.conf \
+      meson test --print-errorlogs
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/wayland-sessions
+    ln -s $out/share/applications/sm.puri.Phosh.desktop $out/share/wayland-sessions
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A pure Wayland shell prototype for GNOME on mobile devices";
+    homepage = https://source.puri.sm/Librem5/phosh;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/window-managers/phosh/fix-paths.patch b/pkgs/applications/window-managers/phosh/fix-paths.patch
new file mode 100644
index 000000000000..2299ba56cecf
--- /dev/null
+++ b/pkgs/applications/window-managers/phosh/fix-paths.patch
@@ -0,0 +1,10 @@
+--- a/data/phosh.in
++++ b/data/phosh.in
+@@ -1,6 +1,6 @@
+ #!/bin/sh
+ 
+-ROOTSTON="/usr/bin/rootston"
++ROOTSTON="@rootston@"
+ ROOTSTON_INI="@pkgdatadir@/rootston.ini"
+ 
+ if [ -x @wlrootsdir@/rootston ]; then
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29ac576926a2..e6771839b849 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5401,6 +5401,8 @@ in
 
   phodav = callPackage ../tools/networking/phodav { };
 
+  phosh = callPackage ../applications/window-managers/phosh { };
+
   pinentry = callPackage ../tools/security/pinentry {
     libcap = if stdenv.isDarwin then null else libcap;
     gcr = null;
