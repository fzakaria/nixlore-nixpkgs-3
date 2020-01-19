From: "kjuvi" <quentin.vaucher@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphui: init at 1.1.1
Date: Sun, 19 Jan 2020 11:32:43 +0000
Message-ID: <78021.patch.d68ae2cf0e14@nixpkgs.nixlore.dev>
In-Reply-To: <78021@nixpkgs.nixlore.dev>
References: <78021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78021/commits/d68ae2cf0e14da1433597f68857a837e80a9e031
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/graphui/default.nix | 75 +++++++++++++++++++
 .../graphics/graphui/fix-paths.patch          | 13 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/applications/graphics/graphui/default.nix
 create mode 100644 pkgs/applications/graphics/graphui/fix-paths.patch

diff --git a/pkgs/applications/graphics/graphui/default.nix b/pkgs/applications/graphics/graphui/default.nix
new file mode 100644
index 000000000000..09dd2caed8fe
--- /dev/null
+++ b/pkgs/applications/graphics/graphui/default.nix
@@ -0,0 +1,75 @@
+{ stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, vala
+, pkg-config
+, pantheon
+, python3
+, desktop-file-utils
+, glib
+, graphviz
+, gtk3
+, gtksourceview
+, libgee
+, substituteAll
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "graphui";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "artemanufrij";
+    repo = pname;
+    rev = version;
+    sha256 = "19r44rw0chvj7yrqf35rvpg1yziv25d43h392qnwbmifnq1kbfcs";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      graphviz = "${graphviz}/bin/";
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+    python3
+    desktop-file-utils
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    gtksourceview
+    graphviz
+    libgee
+    pantheon.granite
+  ];
+
+  postPatch = ''
+    chmod +x meson/post_install.py
+    patchShebangs meson/post_install.py
+  '';
+
+  passthru = {
+    updateScript = pantheon.updateScript {
+      attrPath = pname;
+    };
+  };
+
+  meta = with stdenv.lib; {
+    description = "Graph visualization based on graphviz";
+    homepage = "https://github.com/artemanufrij/graphui";
+    maintainers = with maintainers; [ kjuvi ] ++ pantheon.maintainers;
+    platforms = platforms.linux;
+    license = licenses.lgpl2Plus;
+  };
+}
+  
diff --git a/pkgs/applications/graphics/graphui/fix-paths.patch b/pkgs/applications/graphics/graphui/fix-paths.patch
new file mode 100644
index 000000000000..d9ffaf860531
--- /dev/null
+++ b/pkgs/applications/graphics/graphui/fix-paths.patch
@@ -0,0 +1,13 @@
+diff --git a/src/Services/GraphViz.vala b/src/Services/GraphViz.vala
+index 213d4e5..192b8dd 100644
+--- a/src/Services/GraphViz.vala
++++ b/src/Services/GraphViz.vala
+@@ -76,7 +76,7 @@ namespace GraphUI.Services {
+             }
+             output_image = GraphUIApp.instance.CACHE_FOLDER + "/output.svg";
+ 
+-            string[] spawn_args = {format, "-T%s".printf (type), "%s".printf (output_txt), "-o", "%s".printf (output_image)};
++            string[] spawn_args = {"@graphviz@" + format, "-T%s".printf (type), "%s".printf (output_txt), "-o", "%s".printf (output_image)};
+             string[] spawn_env = Environ.get ();
+ 
+             string processout = "";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37829bedefbf..e324ba14acc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19333,6 +19333,8 @@ in
 
   graphicsmagick-imagemagick-compat = callPackage ../applications/graphics/graphicsmagick/compat.nix { };
 
+  graphui = callPackage ../applications/graphics/graphui/default.nix { };
+
   grisbi = callPackage ../applications/office/grisbi { gtk = gtk3; };
 
   gtkpod = callPackage ../applications/audio/gtkpod { };
