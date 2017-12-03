From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] way-cooler: 0.5.2 -> 0.6.2
Date: Sun, 03 Dec 2017 20:37:58 +0000
Message-ID: <32285.patch.83cdc16511af@nixpkgs.nixlore.dev>
In-Reply-To: <32285@nixpkgs.nixlore.dev>
References: <32285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32285/commits/83cdc16511af2d88ec4381d9c6a169b1d83f1537
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/way-cooler/bar.diff       |  37 +++++
 .../window-managers/way-cooler/default.nix    | 133 ++++++++++++++++--
 2 files changed, 156 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/applications/window-managers/way-cooler/bar.diff

diff --git a/pkgs/applications/window-managers/way-cooler/bar.diff b/pkgs/applications/window-managers/way-cooler/bar.diff
new file mode 100644
index 000000000000..e60ebabe9833
--- /dev/null
+++ b/pkgs/applications/window-managers/way-cooler/bar.diff
@@ -0,0 +1,37 @@
+--- bar.py.txt.orig	2017-12-05 18:10:20.108569182 +0300
++++ ./bar.py.txt	2017-12-10 21:42:10.622781945 +0300
+@@ -5,6 +5,7 @@ import datetime
+ import json
+ from time import sleep
+ from pydbus import SessionBus
++from glob import glob
+ 
+ BUS = SessionBus()
+ LAYOUT = BUS.get(bus_name='org.way-cooler', object_path='/org/way_cooler/Layout')
+@@ -32,7 +33,7 @@ def main():
+             output += func()
+         print(output)
+         sys.stdout.flush()
+-        sleep(.1)
++        sleep(1)
+ 
+ def get_workspaces(layout_json):
+     """Gets the workspace names from the layout json"""
+@@ -49,9 +50,14 @@ def get_time():
+     return datetime.datetime.now().strftime('  %a %b %d  %H:%M  ')
+ 
+ def get_battery():
+-    with open("/sys/class/power_supply/BAT0/capacity", "r") as f:
+-        bat = f.readlines()
+-    return bat[0].strip() + "% Battery"
++    try:
++        [path] = glob("/sys/class/power_supply/BAT?/capacity")
++        with open(path, "r") as f:
++            bat = f.readlines()
++            result = bat[0].strip() + "% Battery"
++    except Exception:
++        result = ""
++    return result
+ 
+ def format_workspaces(layout, workspaces, active_workspace):
+     workspaces = "  " + workspaces.replace(" ", "  ") + "  "
diff --git a/pkgs/applications/window-managers/way-cooler/default.nix b/pkgs/applications/window-managers/way-cooler/default.nix
index 75c9e6ecf8c8..4ce27e85b37a 100755
--- a/pkgs/applications/window-managers/way-cooler/default.nix
+++ b/pkgs/applications/window-managers/way-cooler/default.nix
@@ -1,27 +1,132 @@
-{ stdenv, fetchFromGitHub, rustPlatform, pkgconfig
-, wayland, xwayland, wlc, dbus_libs, dbus_glib, cairo, libxkbcommon }:
+{ stdenv, fetchFromGitHub, fetchurl, rustPlatform, pkgconfig, makeWrapper, symlinkJoin, writeShellScriptBin
+, wayland, wlc, dbus_libs, dbus_glib, cairo, libxkbcommon, pam, python3Packages, lemonbar
+}:
 
 with rustPlatform;
 
-buildRustPackage rec {
-  name = "way-cooler-${version}";
-  version = "0.5.2";
+let
+  # refer to
+  # https://github.com/way-cooler/way-cooler.github.io/blob/master/way-cooler-release-i3-default.sh
+  # for version numbers
+  version = "0.6.2";
+  way-cooler = buildRustPackage rec {
+    name = "way-cooler-${version}";
 
-  src = fetchFromGitHub {
-    owner = "way-cooler";
-    repo = "way-cooler";
-    rev = "v${version}";
-    sha256 = "10s01x54kwjm2c85v57i6g3pvj5w3wpkjblj036mmd865fla1brb";
+    src = fetchFromGitHub {
+      owner = "way-cooler";
+      repo = "way-cooler";
+      rev = "v${version}";
+      sha256 = "16zswn17c11piby899ciq386m7h7vjvr96f75l35qiswkmwb83kj";
+    };
+
+    cargoSha256 = "1b1mzjicgz1s0gvxq0d54l7r8jnyl0yzmv801n78yl4hwmmf7clv";
+
+    buildInputs = [ wlc dbus_libs dbus_glib cairo libxkbcommon ];
+
+    nativeBuildInputs = [ pkgconfig makeWrapper ];
+
+    postBuild = ''
+      mkdir -p $out/etc
+      cp -r config $out/etc/way-cooler
+    '';
+    # prior v0.7 https://github.com/way-cooler/way-cooler/issues/395
+    postFixup = ''
+      wrapProgram $out/bin/way-cooler \
+        --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ wayland ]}"
+    '';
+  };
+  wc-bg = buildRustPackage rec {
+    name = "wc-bg-${version}";
+    version = "0.2.1";
+
+    src = fetchFromGitHub {
+      owner = "way-cooler";
+      repo = "way-cooler-bg";
+      rev = "v${version}";
+      sha256 = "0xg19vz6r054dvhlwgj9pq36pv7xyc4canb8cm4bxgil4rar47bc";
+    };
+
+    cargoSha256 = "1dc4paazcd149arrhp7xx0arxmqasxr2c95iywpifwljq1qnfkl7";
+
+    buildInputs = [ dbus_libs ];
+
+    nativeBuildInputs = [ pkgconfig ];
   };
+  wc-grab = buildRustPackage rec {
+    name = "wc-grab-${version}";
+    version = "0.2.0";
 
-  cargoSha256 = "06qivlybmmc49ksv4232sm1r4hp923xsq4c2ksa4i2azdzc1csdc";
+    src = fetchFromGitHub {
+      owner = "way-cooler";
+      repo = "way-cooler-grab";
+      rev = "v${version}";
+      sha256 = "1pc8rhvzdi6bi8g5w03i0ygbcpks9051c3d3yc290rgmmmmkmnwq";
+    };
 
-  buildInputs = [ wlc dbus_libs dbus_glib cairo libxkbcommon ];
+    cargoSha256 = "06h5bq68ypwd74fwj06fxflfjjqd1gvpdf55jkan5l5jx6n1xjhs";
+
+    buildInputs = [ dbus_libs ];
+
+    nativeBuildInputs = [ pkgconfig ];
+  };
+  wc-lock = buildRustPackage rec {
+    name = "wc-lock-${version}";
+    version = "0.1.0";
 
-  nativeBuildInputs = [ pkgconfig ];
+    src = fetchFromGitHub {
+      owner = "way-cooler";
+      repo = "way-cooler-lock";
+      rev = "v${version}";
+      sha256 = "1dimxypmba6i7ziglhy3577j05q0s4k8l4khs2p8bgkrc8i0g0lh";
+    };
+
+    cargoSha256 = "1sbp86vk8fbq90kcw3hn9lxidnls9dr2pgxknvfpp5cidlqxdbfw";
+
+    buildInputs = [ pam ];
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    postFixup = ''
+      wrapProgram $out/bin/wc-lock \
+        --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ libxkbcommon ]}"
+    '';
+  };
+  # https://github.com/way-cooler/way-cooler/issues/446
+  wc-bar-bare = stdenv.mkDerivation {
+    name = "wc-bar-bare-2017-12-05";
+
+    src = fetchurl {
+      url = "https://github.com/way-cooler/way-cooler/files/1529701/bar.py.txt";
+      sha256 = "1n1rf1k02i6vimr9n0iksf65phhyy96i5wh5d0rrx7yqki3dh6ka";
+    };
+
+    unpackPhase = "cat $src > bar.py.txt";
+
+    # https://github.com/way-cooler/way-cooler/issues/446#issuecomment-350567833
+    patches = [ ./bar.diff ];
+
+    pythonPath = with python3Packages; [ pydbus ];
+    nativeBuildInputs = with python3Packages; [ python wrapPython ];
+
+    installPhase = ''
+      install -Dm755 bar.py.txt $out/bin/bar.py
+      patchShebangs $out/bin/bar.py
+      wrapPythonPrograms
+    '';
+  };
+  wc-bar = writeShellScriptBin "lemonbar" ''
+    SELECTED="#000000"
+    SELECTED_OTHER_WORKSPACE="#555555"
+    BACKGROUND="#4E2878"
+    # https://github.com/way-cooler/way-cooler/issues/446#issuecomment-349471439
+    sleep 5
+    ${wc-bar-bare}/bin/bar.py $SELECTED $BACKGROUND $SELECTED_OTHER_WORKSPACE 2> /tmp/bar_debug.txt | ${lemonbar}/bin/lemonbar -B $BACKGROUND -F "#FFF" -n "lemonbar" -p -d
+  '';
+in symlinkJoin {
+  name = "way-cooler-with-extensions-${version}";
+  paths = [ way-cooler wc-bg wc-grab wc-lock wc-bar ];
 
   meta = with stdenv.lib; {
-    broken = true;
     description = "Customizable Wayland compositor (window manager)";
     longDescription = ''
       Way Cooler is a customizable tiling window manager written in Rust
