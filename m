From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvls: init at 20.0
Date: Wed, 25 Mar 2020 23:06:29 +0000
Message-ID: <83386.patch.f191c19761d5@nixpkgs.nixlore.dev>
In-Reply-To: <83386@nixpkgs.nixlore.dev>
References: <83386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83386/commits/f191c19761d51de7d9042941ec297185408c7f56
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gvls/default.nix       | 81 +++++++++++++++++++
 .../tools/gvls/vapidir-option.patch           | 32 ++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 115 insertions(+)
 create mode 100644 pkgs/development/tools/gvls/default.nix
 create mode 100644 pkgs/development/tools/gvls/vapidir-option.patch

diff --git a/pkgs/development/tools/gvls/default.nix b/pkgs/development/tools/gvls/default.nix
new file mode 100644
index 000000000000..45620f42bd80
--- /dev/null
+++ b/pkgs/development/tools/gvls/default.nix
@@ -0,0 +1,81 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, fetchpatch
+, meson
+, ninja
+, pkg-config
+, glib
+, vala
+, jsonrpc-glib
+, json-glib
+, gtk3
+, pango
+, gtksourceview3
+, libgee
+, vala-lint
+, gobject-introspection
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gvls";
+  version = "20.0";
+
+  outputs = [ "out" "dev" "devdoc" ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "esodan";
+    repo = "gvls";
+    rev = "${pname}-${version}";
+    sha256 = "sha256-Y/nMdMNyW7YYBIWJAmMOcaxx2+1940R42WaSGeDwp/8=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook
+  ];
+
+  patches = [
+    # https://gitlab.gnome.org/esodan/gvls/-/merge_requests/14
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/esodan/gvls/-/commit/35930cc5797f3834491dae837d996371a751c7de.patch";
+      sha256 = "sha256-tDAWLhOCJ+t0UaFEZD9EZKrSI/4FzhE4sZtelx+/wF0=";
+    })
+  ];
+
+  mesonFlags = [
+    "-Dvapidir=${placeholder "out"}/share"
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    gtksourceview3
+    json-glib
+    jsonrpc-glib
+    libgee
+    pango
+  ];
+  # Tests fail, probably they need http support not available inside the
+  # sandbox
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    vala
+    vala-lint
+  ];
+
+  meta = with lib; {
+    description = "Language Server Provider for Vala";
+    homepage = "https://gitlab.gnome.org/esodan/gvls";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ worldofpeace ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/gvls/vapidir-option.patch b/pkgs/development/tools/gvls/vapidir-option.patch
new file mode 100644
index 000000000000..05d1f469b9ea
--- /dev/null
+++ b/pkgs/development/tools/gvls/vapidir-option.patch
@@ -0,0 +1,32 @@
+diff --git i/meson.build w/meson.build
+index a02b053..062ce7d 100644
+--- i/meson.build
++++ w/meson.build
+@@ -84,8 +84,15 @@ vala_dep_str = 'libvala-@0@'.format (vala_version)
+ vala_dep = dependency(vala_dep_str)
+ vapiprefix = vala_dep.get_pkgconfig_variable('prefix')
+ vapidatadir = vala_dep.get_pkgconfig_variable('datadir')
+-vapidir = join_paths (vapiprefix,vapidatadir,'vala','vapi')
+-VAPIDIR = vala_dep.get_pkgconfig_variable ('vapidir')
++vapidir_option = get_option('vapidir')
++if vapidir_option != ''
++  message('Using user provided vapidir location' + vapidir_option)
++  vapidir = vapidir_option
++  VAPIDIR = vapidir_option
++else
++  vapidir = join_paths (vapiprefix,vapidatadir,'vala','vapi')
++  VAPIDIR = vala_dep.get_pkgconfig_variable ('vapidir')
++endif
+ 
+ inc_rooth = include_directories ('.')
+ inc_rooth_dep = declare_dependency (include_directories : inc_rooth)
+diff --git i/meson_options.txt w/meson_options.txt
+index dc4aeb0..3bf0e11 100644
+--- i/meson_options.txt
++++ w/meson_options.txt
+@@ -1,4 +1,5 @@
+ option('vala-version', type: 'string', value : '', description : 'Use another version of Vala (only the latest is officially supported)')
++option('vapidir', type: 'string', value : '', description : 'Use a specific location for vapidir of vala')
+ option('ui', type: 'boolean', value : 'true', description : 'Build UI libraries')
+ option('gedit-plugin', type: 'boolean', value : 'false', description : 'Build GEdit plugin (ui is requed)')
+ option('interactive', type: 'boolean', value : 'false', description : 'Makes UI tests interactive, so auto-close is disable')
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ef9a8cc03bf..2b6ee771be78 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13695,6 +13695,8 @@ in
     guile = guile_1_8;
   };
 
+  gvls = callPackage ../development/tools/gvls { };
+
   gwrap = callPackage ../development/tools/guile/g-wrap {
     guile = guile_2_0;
   };
