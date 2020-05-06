From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] themix-gui: init at 1.13.2.1
Date: Wed, 06 May 2020 04:52:39 +0000
Message-ID: <87054.patch.b7097ead94d5@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/b7097ead94d5a7780dbab9db4a33f50748d4d42e
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themix/default.nix     | 12 ++++
 pkgs/applications/misc/themix/gui/default.nix | 23 +++++++
 .../misc/themix/gui/oomox_root.patch          | 15 +++++
 .../misc/themix/gui/unwrapped.nix             | 67 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 5 files changed, 121 insertions(+)
 create mode 100644 pkgs/applications/misc/themix/default.nix
 create mode 100644 pkgs/applications/misc/themix/gui/default.nix
 create mode 100644 pkgs/applications/misc/themix/gui/oomox_root.patch
 create mode 100644 pkgs/applications/misc/themix/gui/unwrapped.nix

diff --git a/pkgs/applications/misc/themix/default.nix b/pkgs/applications/misc/themix/default.nix
new file mode 100644
index 000000000000..cf8fd70b8d8c
--- /dev/null
+++ b/pkgs/applications/misc/themix/default.nix
@@ -0,0 +1,12 @@
+{ callPackage }:
+
+rec {
+  themix-gui = callPackage ./gui {
+    unwrapped = callPackage ./gui/unwrapped.nix {};
+    plugins = with themixPlugins; [
+    ];
+  };
+
+  themixPlugins = {
+  };
+}
diff --git a/pkgs/applications/misc/themix/gui/default.nix b/pkgs/applications/misc/themix/gui/default.nix
new file mode 100644
index 000000000000..56b2dc7bf94f
--- /dev/null
+++ b/pkgs/applications/misc/themix/gui/default.nix
@@ -0,0 +1,23 @@
+{ unwrapped, symlinkJoin, plugins ? [] }:
+
+let
+  unwrappedWithPlugins = symlinkJoin {
+    name = unwrapped.name + "-oomox-root";
+    paths = [ unwrapped ] ++ plugins; 
+  };
+in
+
+if builtins.length plugins == 0
+then unwrapped
+else unwrapped.overrideAttrs (old: {
+  name = with old; "${pname}-${version}-with-plugins";
+
+  buildInputs = old.buildInputs ++ plugins;
+
+  preFixup = old.preFixup + ''
+    gappsWrapperArgs+=(
+        --set OOMOX_ROOT "${unwrappedWithPlugins}/opt/oomox"
+        --prefix PATH : "$PATH"
+    )
+  '';
+})
diff --git a/pkgs/applications/misc/themix/gui/oomox_root.patch b/pkgs/applications/misc/themix/gui/oomox_root.patch
new file mode 100644
index 000000000000..00dbc851b0f9
--- /dev/null
+++ b/pkgs/applications/misc/themix/gui/oomox_root.patch
@@ -0,0 +1,15 @@
+diff --git a/oomox_gui/config.py b/oomox_gui/config.py
+index 4bfd874c..5a43b3dd 100644
+--- a/oomox_gui/config.py
++++ b/oomox_gui/config.py
+@@ -3,7 +3,9 @@ import os
+ 
+ SCRIPT_DIR = os.path.dirname(os.path.realpath(__file__))
+ 
+-OOMOX_ROOT_DIR = os.path.abspath(os.path.join(SCRIPT_DIR, "../"))
++OOMOX_ROOT_DIR = os.getenv("OOMOX_ROOT")
++if not OOMOX_ROOT_DIR:
++    OOMOX_ROOT_DIR = os.path.abspath(os.path.join(SCRIPT_DIR, "../"))
+ 
+ COLORS_DIR = os.path.join(
+     OOMOX_ROOT_DIR, "colors/"
diff --git a/pkgs/applications/misc/themix/gui/unwrapped.nix b/pkgs/applications/misc/themix/gui/unwrapped.nix
new file mode 100644
index 000000000000..cfc8e82efd11
--- /dev/null
+++ b/pkgs/applications/misc/themix/gui/unwrapped.nix
@@ -0,0 +1,67 @@
+{ stdenv, fetchFromGitHub, wrapGAppsHook, python3, gettext
+, gtk3, gobject-introspection, hicolor-icon-theme
+}:
+
+stdenv.mkDerivation rec {
+  pname = "themix-gui";
+  version = "1.13.2.1";
+
+  src = fetchFromGitHub {
+    owner = "themix-project";
+    repo = "oomox";
+    rev = version;
+    sha256 = "07lq5bmhbpnf9nqsn6krfgc1inyzpmmzwkmckjajghg44mhcwvvi";
+  };
+
+  patches = [ ./oomox_root.patch ];
+
+  postPatch = ''
+    patchShebangs .
+
+    for bin in packaging/bin/*; do
+        sed -i "$bin" -e "s@\(/opt/oomox/\)@$out\1@"
+        sed -i "$bin" -e "s@exec \(python3\)@exec ${python3}/bin/\1@"
+    done
+
+    # No need to remove .git* in git submodules
+    sed -i Makefile -e '/$(RM) -r .\+\.git\*/d'
+  '';
+
+  nativeBuildInputs = [ wrapGAppsHook ];
+
+  buildInputs = [ python3 ] ++ (with python3.pkgs; [
+    pygobject3
+  ]) ++ [
+    gettext gtk3 gobject-introspection hicolor-icon-theme
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    python -O -m compileall oomox_gui
+    runHook postBuild
+  '';
+
+  # No tests
+  doCheck = false; 
+
+  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
+
+  installTargets = "install_gui";
+
+  postInstall = ''
+    sed -i "$out/share/applications/com.github.themix_project.Oomox.desktop" \
+        -e "s@Exec=\(oomox-gui\)@Exec=$out/bin/\1@"
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Plugin-based theme designer GUI for desktop/console environments";
+    inherit (src.meta) homepage;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ mnacamura ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4610cce7a00f..04af49b9247f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30577,6 +30577,10 @@ in
 
   terranix = callPackage ../applications/networking/cluster/terranix {};
 
+  inherit (callPackage ../applications/misc/themix {})
+  themix-gui
+  themixPlugins;
+
   tilt = callPackage ../applications/networking/cluster/tilt {};
 
   timeular = callPackage ../applications/office/timeular {};
