From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gobject-introspection: Separate tools and library
Date: Wed, 20 May 2020 00:57:52 +0000
Message-ID: <88222.patch.278bf51b70cc@nixpkgs.nixlore.dev>
In-Reply-To: <88222@nixpkgs.nixlore.dev>
References: <88222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88222/commits/278bf51b70ccbc29114367cd15b273e8fdb22979
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../absolute-python-shebang.patch             | 17 +++++
 .../gobject-introspection/default.nix         | 66 +++++++++++++++++--
 .../gobject-introspection/setup-hook.sh       |  2 +-
 pkgs/top-level/all-packages.nix               | 13 +++-
 4 files changed, 89 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/libraries/gobject-introspection/absolute-python-shebang.patch

diff --git a/pkgs/development/libraries/gobject-introspection/absolute-python-shebang.patch b/pkgs/development/libraries/gobject-introspection/absolute-python-shebang.patch
new file mode 100644
index 000000000000..7671347acdda
--- /dev/null
+++ b/pkgs/development/libraries/gobject-introspection/absolute-python-shebang.patch
@@ -0,0 +1,17 @@
+diff --git a/py-tools/meson.build b/py-tools/meson.build
+index 2fff98d5..7784fffc 100644
+--- a/py-tools/meson.build
++++ b/py-tools/meson.build
+@@ -9,11 +9,7 @@ if with_doctool
+   tools += [['g-ir-doc-tool', 'docmain', 'doc_main']]
+ endif
+
+-if cc.get_id() == 'msvc'
+-  python_cmd = '/usr/bin/env ' + python.path()
+-else
+-  python_cmd = '/usr/bin/env python@0@'.format(python.language_version().split('.')[0])
+-endif
++python_cmd = @python_bin@
+
+ tool_output = []
+ foreach tool : tools
diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index b87cac6bfe97..44df7db5bd59 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -1,9 +1,11 @@
 { stdenv
+, buildPackages
 , fetchurl
 , fetchFromGitLab
 , glib
 , flex
 , bison
+, makeSetupHook
 , meson
 , ninja
 , gtk-doc
@@ -17,22 +19,45 @@
 , cairo
 , gnome3
 , substituteAll
+, writeText
 , nixStoreDir ? builtins.storeDir
-, x11Support ? true
+, x11Support ? stdenv.buildPlatform == stdenv.hostPlatform
+, build_library_and_c_tools ? true
+, build_python_tools ? true
+, gi_cross_use_prebuilt_gi ? false
+, build_introspection_data ?
+    build_library_and_c_tools &&
+    (build_python_tools || gi_cross_use_prebuilt_gi)
+, gobject-introspection-py-tools ? null
 }:
 
 # now that gobject-introspection creates large .gir files (eg gtk3 case)
 # it may be worth thinking about using multiple derivation outputs
 # In that case its about 6MB which could be separated
 
+assert build_library_and_c_tools || build_python_tools;
+assert build_introspection_data -> build_library_and_c_tools;
+assert gi_cross_use_prebuilt_gi -> gobject-introspection-py-tools != null;
+
+let
+  giSetupHook = makeSetupHook {
+    name = "gobject-introspection-hook";
+  } ./setup-hook.sh;
+  mkFlag = name: cond: "-D${name}=${if cond then "true" else "false"}";
+in
+
 stdenv.mkDerivation rec {
   pname = "gobject-introspection";
   version = "1.65-pre${stdenv.lib.strings.substring 0 7 src.rev}";
 
   # outputs TODO: share/gobject-introspection-1.0/tests is needed during build
   # by pygobject3 (and maybe others), but it's only searched in $out
-  outputs = [ "out" "dev" "devdoc" "man" ];
-  outputBin = "dev";
+  outputs = [ "out" ]
+    ++ stdenv.lib.optionals build_library_and_c_tools [ "dev" "bin" ]
+    ++ [ "devdoc" "man" ];
+
+  # Do not propogate the "bin" output, as it refers to the dev output.
+  propagatedBuildOutputs = stdenv.lib.optional build_library_and_c_tools "out";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -49,6 +74,13 @@ stdenv.mkDerivation rec {
     (substituteAll {
       src = ./absolute_shlib_path.patch;
       inherit nixStoreDir;
+    })
+	# We use this during the build, so patch shebangs in the fixed phase is too
+	# later. This is a template for string substitution so patch shebangs of
+	# the source is also too early.
+    (substituteAll {
+      src = ./absolute-python-shebang.patch;
+      python_bin = stdenv.lib.escapeShellArg python3.interpreter;
     })
   ] ++ stdenv.lib.optionals x11Support [
     # Hardcode the cairo shared library path in the Cairo gir shipped with this package.
@@ -70,11 +102,14 @@ stdenv.mkDerivation rec {
     docbook_xml_dtd_43 # FIXME: remove in next release
     docbook_xml_dtd_45
     python3
-    setupHook # move .gir files
+  ] ++ stdenv.lib.optionals (build_introspection_data && !gi_cross_use_prebuilt_gi) [
+    giSetupHook # move .gir files
   ];
 
   buildInputs = [
     python3
+  ] ++ stdenv.lib.optionals gi_cross_use_prebuilt_gi [
+    gobject-introspection-py-tools
   ];
 
   checkInputs = stdenv.lib.optionals stdenv.isDarwin [
@@ -86,12 +121,24 @@ stdenv.mkDerivation rec {
     glib
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
-    "--datadir=${placeholder "dev"}/share"
     "-Ddoctool=disabled"
     "-Dcairo=disabled"
     "-Dgtk_doc=true"
-  ];
+    (mkFlag "build_library_and_c_tools" build_library_and_c_tools)
+    (mkFlag "build_python_tools" build_python_tools)
+    (mkFlag "gi_cross_use_prebuilt_gi" gi_cross_use_prebuilt_gi)
+    (mkFlag "build_introspection_data" build_introspection_data)
+  ] ++ stdenv.lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    ("--cross-file=" + writeText "cross-file.conf" (''
+      [binaries]
+      exe_wrapper = ${stdenv.lib.escapeShellArg (stdenv.hostPlatform.emulator buildPackages)}
+    ''))
+    "-Dgi_cross_ldd_wrapper=${buildPackages.prelink}/bin/prelink-rtld"
+    "-Dgi_cross_binary_wrapper=${stdenv.hostPlatform.emulator buildPackages}"
+  ] ++ stdenv.lib.optional build_library_and_c_tools "--datadir=${placeholder "dev"}/share";
 
   doCheck = !stdenv.isAarch64;
 
@@ -108,7 +155,12 @@ stdenv.mkDerivation rec {
     rm $out/lib/libregress-1.0${stdenv.targetPlatform.extensions.sharedLibrary}
   '';
 
-  setupHook = ./setup-hook.sh;
+  # Remove the bindir from the pkg-config file. We will add it back in a wrapper.
+  postInstall = stdenv.lib.optionalString build_library_and_c_tools ''
+    sed -i '/bindir/d' "$out/lib/pkgconfig"/*.pc
+  '';
+
+  setupHook = if build_python_tools then giSetupHook else null;
 
   passthru = {
     updateScript = gnome3.updateScript {
diff --git a/pkgs/development/libraries/gobject-introspection/setup-hook.sh b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
index 6bee47aeb096..50571a8f914d 100644
--- a/pkgs/development/libraries/gobject-introspection/setup-hook.sh
+++ b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
@@ -10,7 +10,7 @@ make_gobject_introspection_find_gir_files() {
     fi
 }
 
-addEnvHooks "$hostOffset" make_gobject_introspection_find_gir_files
+addEnvHooks "$targetOffset" make_gobject_introspection_find_gir_files
 
 giDiscoverSelf() {
     if [ -d "$prefix/lib/girepository-1.0" ]; then
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fe90fc8091c..9379a51a5b95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12047,11 +12047,22 @@ in
   gns3-gui = gns3Packages.guiStable;
   gns3-server = gns3Packages.serverStable;
 
-  gobject-introspection = callPackage ../development/libraries/gobject-introspection {
+  gobject-introspection-full-classic = callPackage ../development/libraries/gobject-introspection {
     nixStoreDir = config.nix.storeDir or builtins.storeDir;
     inherit (darwin) cctools;
   };
 
+  gobject-introspection-py-tools = gobject-introspection-full-classic.override {
+    build_python_tools = true;
+    build_library_and_c_tools = false;
+  };
+
+  gobject-introspection = gobject-introspection-full-classic.override {
+    build_python_tools = false;
+    build_library_and_c_tools = true;
+    gi_cross_use_prebuilt_gi = true;
+  };
+
   goocanvas = callPackage ../development/libraries/goocanvas { };
   goocanvas2 = callPackage ../development/libraries/goocanvas/2.x.nix { };
   goocanvasmm2 = callPackage ../development/libraries/goocanvasmm { };
