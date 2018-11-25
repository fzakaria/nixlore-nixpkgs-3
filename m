From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edex-ui: init at 2.2.2
Date: Sun, 25 Nov 2018 01:54:55 +0000
Message-ID: <51006.patch.b3e4a426fa0d@nixpkgs.nixlore.dev>
In-Reply-To: <51006@nixpkgs.nixlore.dev>
References: <51006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51006/commits/b3e4a426fa0de5bdbb805767e2fb585d73e8a6b1
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/edex-ui/buildNativeModule.nix        |  42 +++++++
 pkgs/applications/misc/edex-ui/default.nix    | 107 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   7 ++
 3 files changed, 156 insertions(+)
 create mode 100644 pkgs/applications/misc/edex-ui/buildNativeModule.nix
 create mode 100644 pkgs/applications/misc/edex-ui/default.nix

diff --git a/pkgs/applications/misc/edex-ui/buildNativeModule.nix b/pkgs/applications/misc/edex-ui/buildNativeModule.nix
new file mode 100644
index 000000000000..bd9da9988c4f
--- /dev/null
+++ b/pkgs/applications/misc/edex-ui/buildNativeModule.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, fetchNodeModules, python2, electron, nodePackages }:
+{ name, src, nodejs, sha256, headerSHA256 }:
+
+let
+  plat = {
+    "i686-linux" = "ia32";
+    "x86_64-linux" = "x64";
+  }.${stdenv.hostPlatform.system};
+
+  headers = fetchurl {
+    url = "https://atom.io/download/electron/v${electron.version}/iojs-v${electron.version}.tar.gz";
+    sha256 = headerSHA256;
+  };
+in stdenv.mkDerivation rec {
+  inherit src name;
+
+  node_modules = fetchNodeModules {
+    inherit src nodejs sha256;
+  };
+
+  configurePhase = ''
+    cp -r ${node_modules} node_modules
+  '';
+
+  nativeBuildInputs = [
+    nodejs
+    python2
+    nodePackages.node-gyp
+  ];
+
+  buildPhase = ''
+    HOME=. node-gyp rebuild \
+      --arch=${plat} \
+      --target=${electron.version} \
+      --tarball=${headers}
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r * $out
+  '';
+}
diff --git a/pkgs/applications/misc/edex-ui/default.nix b/pkgs/applications/misc/edex-ui/default.nix
new file mode 100644
index 000000000000..2e446194b17d
--- /dev/null
+++ b/pkgs/applications/misc/edex-ui/default.nix
@@ -0,0 +1,107 @@
+{ stdenv, fetchFromGitHub, fetchNodeModules, buildNativeModule
+, xsel, nodejs
+, glib, gnome3, electron, xdg_utils, makeWrapper, wrapGAppsHook, makeDesktopItem }:
+
+stdenv.mkDerivation rec {
+  pname = "edex-ui";
+  version = "2.2.2";
+
+  src = fetchFromGitHub {
+    owner = "GitSquared";
+    repo = "edex-ui";
+    rev = "v${version}";
+    sha256 = "128xmz57g9ifjg6vfx9s65v7bdc52fvlj6qc4sg9phhalng3glbk";
+  };
+
+  node_modules_root = fetchNodeModules {
+    inherit src nodejs;
+    sha256 = "14hsplpsvs441lv1blx4s3lb9bn4gp7a8hgd9i1dqgcppvcqjsni";
+  };
+
+  node_modules_src = fetchNodeModules {
+    inherit nodejs;
+    src = "${src}/src";
+    sha256 = "14hsplpsvs441lv1blx4s3lb9bn4gp7a8hgd9i1dqgcppvcqjsni";
+  };
+
+  node_pty = buildNativeModule {
+    inherit nodejs;
+    name = "node-pty";
+    src = "${node_modules_src}/node-pty";
+    sha256 = "0zyrg5qj2ggf42yhk9qmgx945bla8s9dnadjgdfyc35p33l46rd4";
+    headerSHA256 = "1r2abk4byq0nwzy7snb7rrd470xb1shd9vy08x5w6idad4ijl40f";
+  };
+
+  desktopItem = makeDesktopItem rec {
+    name = "eDEX-UI";
+    exec = "@out@/bin/edex-ui";
+    icon = "@out@/share/edex-ui/media/logo.svg";
+    comment = "eDEX-UI sci-fi interface";
+    desktopName = "eDEX-UI";
+    categories = "System;";
+  };
+
+  buildInputs = [
+    glib
+    gnome3.gsettings_desktop_schemas
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    wrapGAppsHook
+  ];
+
+  dontWrapGApps = true;
+
+  configurePhase = ''
+    cp -r --no-preserve=all $node_modules_root node_modules
+    cp -r --no-preserve=all $node_modules_src src/node_modules
+  '';
+
+  buildPhase = ''
+    rm -rf src/node_modules/node-pty
+    cp -r $node_pty src/node_modules/node-pty
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/edex-ui
+    mkdir -p $out/share/applications
+
+    cp -r * $out/share/edex-ui
+
+    substitute $desktopItem/share/applications/eDEX-UI.desktop $out/share/applications/eDEX-UI.desktop \
+      --subst-var out
+
+    mkdir -p "$out/share/icons/hicolor/scalable/apps"
+    ln -s "$out/share/edex-ui/media/logo.svg" "$out/share/icons/hicolor/scalable/apps/edex-ui.svg"
+    for i in 16 24 32 48 64 96 128 256 512; do
+      ixi="$i"x"$i"
+      mkdir -p "$out/share/icons/hicolor/$ixi/apps"
+      ln -s "$out/share/edex-ui/media/linuxIcons/$ixi.png" "$out/share/icons/hicolor/$ixi/apps/edex-ui.png"
+    done
+  '';
+
+  postFixup = ''
+    makeWrapper ${electron}/bin/electron $out/bin/edex-ui \
+      --add-flags \
+        "$out/share/edex-ui/src --without-update" \
+        "''${gappsWrapperArgs[@]}" \
+      --prefix PATH : ${stdenv.lib.makeBinPath [ xsel xdg_utils ]}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A fullscreen desktop application resembling a sci-fi computer interface";
+    longDescription = ''
+      eDEX-UI is a fullscreen desktop application resembling a sci-fi computer interface,
+      heavily inspired from DEX-UI and the TRON Legacy movie effects. It runs the shell of
+      your choice in a real terminal, and displays live information about your system. It was
+      made to be used on large touchscreens but will work nicely on a regular desktop computer
+      or perhaps a tablet PC or one of those funky 360° laptops with touchscreens.
+    '';
+    homepage = "https://github.com/GitSquared/edex-ui";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ eadwu ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93a14e062190..5277fc19cb79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23253,6 +23253,13 @@ in
 
   dpkg = callPackage ../tools/package-management/dpkg { };
 
+  edex-ui = callPackage ../applications/misc/edex-ui rec {
+    fetchNodeModules = callPackage ../applications/networking/instant-messengers/rambox/fetchNodeModules.nix { };
+    buildNativeModule = callPackage ../applications/misc/edex-ui/buildNativeModule.nix {
+      inherit electron fetchNodeModules;
+    };
+  };
+
   ekiga = callPackage ../applications/networking/instant-messengers/ekiga { };
 
   dumb = callPackage ../misc/dumb { };
