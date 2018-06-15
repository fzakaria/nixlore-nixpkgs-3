From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] lutris: init at 0.4.18
Date: Fri, 15 Jun 2018 18:19:13 +0000
Message-ID: <42075.patch.8c3c567d054d@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075/commits/8c3c567d054d59ff886dad947ad5962984a831dc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 65 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/applications/misc/lutris/default.nix

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
new file mode 100644
index 000000000000..e1892b706366
--- /dev/null
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -0,0 +1,65 @@
+{ stdenv, buildFHSUserEnv, makeDesktopItem, fetchFromGitHub, python3, gtk3
+, gobjectIntrospection, wrapGAppsHook, xterm, xrandr }:
+
+let
+  inherit (python3.pkgs) buildPythonApplication pyyaml pygobject3 pyxdg evdev;
+
+  lutris = buildPythonApplication rec {
+    name = "lutris-${version}";
+    version = "v0.4.18";
+    enableParallelBuilding = true;
+    nativeBuildInputs = [ wrapGAppsHook ];
+
+    src = fetchFromGitHub {
+      owner = "lutris";
+      repo = "lutris";
+      rev = "${version}";
+      sha256 = "1pgvk3qaaph1dlkrc5cq2jifr3yqlhnqsfa0wkaqzssh9acd5q9b";
+    };
+
+    propagatedBuildInputs = [
+      pyyaml pygobject3 pyxdg evdev gtk3 gobjectIntrospection xterm
+    ];
+
+    postConfigure = ''
+      export HOME=$PWD
+      sed -i "/import traceback/a import gi\ngi.require_version('Gtk', '3.0')" \
+        lutris/util/system.py
+    '';
+
+    makeWrapperArgs = [
+      "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
+      "--prefix XDG_DATA_DIRS : $out/share"
+      "--suffix XDG_DATA_DIRS : $XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
+    ];
+
+    meta = with stdenv.lib; {
+      homepage = "https://lutris.net";
+      description = "Open Source gaming platform for GNU/Linux";
+      license = licenses.gpl3;
+      maintainers = with maintainers; [ chiiruno ];
+      platforms = platforms.linux;
+    };
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "Lutris";
+    exec = "lutris";
+    icon = "lutris";
+    comment = lutris.meta.description;
+    desktopName = "Lutris";
+    genericName = "Gaming Platform";
+    categories = "Network;Game;Emulator;";
+    startupNotify = "false";
+  };
+in
+buildFHSUserEnv rec {
+  name = "lutris";
+  targetPkgs = pkgs: with pkgs; [ lutris xrandr xterm wine ];
+  runScript = "lutris";
+
+  extraInstallCommands = ''
+    mkdir -p "$out/share/applications"
+    cp "${desktopItem}/share/applications/"* $out/share/applications
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a5def85f406..0c00beff86b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17108,6 +17108,8 @@ with pkgs;
     lua = lua5_1;
   };
 
+  lutris = callPackage ../applications/misc/lutris { };
+
   lv2bm = callPackage ../applications/audio/lv2bm { };
 
   lynx = callPackage ../applications/networking/browsers/lynx { };
