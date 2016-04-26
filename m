From: "kcomplexes" <corestore+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added wtftw to packge and module list.
Date: Tue, 26 Apr 2016 11:39:10 +0000
Message-ID: <15000.patch.1a84beba4160@nixpkgs.nixlore.dev>
In-Reply-To: <15000@nixpkgs.nixlore.dev>
References: <15000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15000/commits/1a84beba4160b323f5041d15f48925db6b6641df
X-GitHub-Login: kcomplexes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/x11/window-managers/default.nix  |  1 +
 .../services/x11/window-managers/wtftw.nix    | 28 +++++++++++++
 .../window-managers/wtftw/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 73 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/wtftw.nix
 create mode 100644 pkgs/applications/window-managers/wtftw/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b238003dd0ca..1b9341033d48 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -480,6 +480,7 @@
   ./services/x11/window-managers/twm.nix
   ./services/x11/window-managers/windowlab.nix
   ./services/x11/window-managers/wmii.nix
+  ./services/x11/window-managers/wtftw.nix
   ./services/x11/window-managers/xmonad.nix
   ./services/x11/xfs.nix
   ./services/x11/xserver.nix
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index fce71bbda7e2..533d2101a099 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -27,6 +27,7 @@ in
     ./twm.nix
     ./windowmaker.nix
     ./wmii.nix
+    ./wtftw.nix
     ./xmonad.nix
     ./qtile.nix
     ./none.nix ];
diff --git a/nixos/modules/services/x11/window-managers/wtftw.nix b/nixos/modules/services/x11/window-managers/wtftw.nix
new file mode 100644
index 000000000000..755fd125eebc
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/wtftw.nix
@@ -0,0 +1,28 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.xserver.windowManager.wtftw;
+in
+
+{
+  options = {
+    services.xserver.windowManager.wtftw.enable = mkOption {
+      type = types.bool;
+      default = false;
+      example = true;
+      description = "Enable the wtftw window manager";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.xserver.windowManager.session = singleton {
+      name = "wtftw";
+      start = "
+        ${pkgs.wtftw}/bin/wtftw
+      ";
+    };
+    environment.systemPackages = [ pkgs.wtftw ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/applications/window-managers/wtftw/default.nix b/pkgs/applications/window-managers/wtftw/default.nix
new file mode 100644
index 000000000000..d6fa54cc03f2
--- /dev/null
+++ b/pkgs/applications/window-managers/wtftw/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchgit, rustPlatform, cargo, libXinerama, libX11, xlibs, pkgconfig }:
+
+with import <nixpkgs> { }; with rustPlatform; with xlibs; with stdenv;
+#with rustPlatform;
+
+#with rustPlatform;
+
+buildRustPackage rec {
+  name = "wtftw";
+    src = fetchgit {
+    url = https://github.com/Kintaro/wtftw;
+    rev = "b84fdc04c100ed9d58fbcbd6af072ca553e810f4";
+    sha256 = "09vm2jbdlpamnyg62kzrxcym2cnaz0vcqd3awyiabq507sax6l8l";
+  };
+
+  depsSha256 = "0d0mxbinkryg2rfqwq3p4l49xc7jhrp4bkvxmqz4lr413wvhhbmk";
+
+  buildInputs = [ libXinerama libX11 pkgconfig ];
+  libPath = lib.makeLibraryPath [ libXinerama libX11 ];
+
+  preInstall = ''
+    cargo update
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/xsessions
+    cp -p target/release/wtftw $out/bin/
+    echo "[Desktop Entry]
+      Name=wtftw
+      Exec=/bin/wtftw
+      Type=XSession
+      DesktopName=wtftw" > $out/share/xsessions/wtftw.desktop
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A tiling window manager in Rust";
+    homepage = https://github.com/Kintaro/wtftw;
+    license = stdenv.lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d278b5d24194..6ce9df318cd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16569,6 +16569,8 @@ in
   wmutils-core = callPackage ../tools/X11/wmutils-core { };
 
   wraith = callPackage ../applications/networking/irc/wraith { };
+  
+  wtftw = callPackage ../applications/window-managers/wtftw { };
 
   wxmupen64plus = callPackage ../misc/emulators/wxmupen64plus { };
 
