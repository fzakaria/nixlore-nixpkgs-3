From: "Tim" <l@lalala.ing>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] orca-slicer: add withOpenBambooNetworking option
Date: Wed, 30 Dec 2026 15:27:44 +0000
Message-ID: <609474.patch.270742b1f37e@nixpkgs.nixlore.dev>
In-Reply-To: <609474@nixpkgs.nixlore.dev>
References: <609474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609474/commits/270742b1f37eedc449ba69e1d5f959c776b2f5ab
X-GitHub-Login: l4l4l4l4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Google Gemini)
---
 pkgs/by-name/or/orca-slicer/package.nix       | 13 ++++
 .../patches/network-plugin-dir-env.patch      | 67 +++++++++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/or/orca-slicer/patches/network-plugin-dir-env.patch

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index e62f930b0f05..2a65b2a6405c 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -45,8 +45,10 @@
   libx11,
   libnoise,
   zlib,
+  open-bamboo-networking,
   withSystemd ? clangStdenv.hostPlatform.isLinux,
   withNvidiaGLWorkaround ? false,
+  withOpenBambooNetworking ? false,
 }:
 let
   wxGTK' =
@@ -73,6 +75,11 @@ let
   # The plugin system embeds CPython 3.12 (the version is hardcoded in
   # src/slic3r/plugin/PythonInterpreter.cpp).
   python = python312;
+
+  open-bamboo-networking' = open-bamboo-networking.override {
+    clientType = "orca_slicer";
+    obnVersion = "02.08.04.99";
+  };
 in
 # Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
 # on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
@@ -163,6 +170,9 @@ clangStdenv.mkDerivation (finalAttrs: {
     # Pick https://github.com/prusa3d/PrusaSlicer/pull/14207 to remove unused and insecure ilmbase dependency
     ./patches/no-ilmbase.patch
 
+    # Allow loading the networking plugin directly from ORCA_NETWORK_PLUGIN_DIR
+    ./patches/network-plugin-dir-env.patch
+
     # Fix build with wxWidgets 3.3.4
     # https://github.com/OrcaSlicer/OrcaSlicer/pull/16370
     (fetchpatch {
@@ -255,6 +265,9 @@ clangStdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
       --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+      ${lib.optionalString withOpenBambooNetworking ''
+        --set-default ORCA_NETWORK_PLUGIN_DIR "${open-bamboo-networking'}/plugins"
+      ''}
       ${lib.optionalString withNvidiaGLWorkaround ''
         --set __GLX_VENDOR_LIBRARY_NAME mesa
         --set __EGL_VENDOR_LIBRARY_FILENAMES /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json
diff --git a/pkgs/by-name/or/orca-slicer/patches/network-plugin-dir-env.patch b/pkgs/by-name/or/orca-slicer/patches/network-plugin-dir-env.patch
new file mode 100644
index 000000000000..5c08233616fb
--- /dev/null
+++ b/pkgs/by-name/or/orca-slicer/patches/network-plugin-dir-env.patch
@@ -0,0 +1,67 @@
+--- a/src/slic3r/Utils/BBLNetworkPlugin.cpp
++++ b/src/slic3r/Utils/BBLNetworkPlugin.cpp
+@@ -44,6 +44,14 @@
+     return "unsupported";
+ }
+ 
++boost::filesystem::path get_plugin_folder()
++{
++    if (const char* env_dir = getenv("ORCA_NETWORK_PLUGIN_DIR"); env_dir && *env_dir) {
++        return boost::filesystem::path(env_dir);
++    }
++    return boost::filesystem::path(data_dir()) / "plugins";
++}
++
+ } // namespace
+ 
+ // ============================================================================
+@@ -330,9 +338,7 @@
+         return m_source_module;
+ 
+     std::string library;
+-    std::string data_dir_str = data_dir();
+-    boost::filesystem::path data_dir_path(data_dir_str);
+-    auto plugin_folder = data_dir_path / "plugins";
++    auto plugin_folder = get_plugin_folder();
+ 
+ #if defined(_MSC_VER) || defined(_WIN32)
+     wchar_t lib_wstr[128];
+@@ -408,9 +414,7 @@
+ 
+ std::string BBLNetworkPlugin::get_versioned_library_path(const std::string& version)
+ {
+-    std::string data_dir_str = data_dir();
+-    boost::filesystem::path data_dir_path(data_dir_str);
+-    auto plugin_folder = data_dir_path / "plugins";
++    auto plugin_folder = get_plugin_folder();
+ 
+ #if defined(_MSC_VER) || defined(_WIN32)
+     return (plugin_folder / (std::string(BAMBU_NETWORK_LIBRARY) + "_" + version + ".dll")).string();
+@@ -495,8 +499,7 @@
+ std::vector<std::string> BBLNetworkPlugin::scan_plugin_versions()
+ {
+     std::vector<std::string> discovered_versions;
+-    std::string data_dir_str = data_dir();
+-    boost::filesystem::path plugin_folder = boost::filesystem::path(data_dir_str) / "plugins";
++    boost::filesystem::path plugin_folder = get_plugin_folder();
+ 
+     if (!boost::filesystem::is_directory(plugin_folder)) {
+         return discovered_versions;
+--- a/src/slic3r/GUI/GUI_App.cpp
++++ b/src/slic3r/GUI/GUI_App.cpp
+@@ -4071,6 +4071,15 @@
+ 
+     std::string config_version = app_config->get_network_plugin_version();
+ 
++    if (const char* env_dir = getenv("ORCA_NETWORK_PLUGIN_DIR"); env_dir && *env_dir) {
++        should_load_networking_plugin = true;
++        config_version = get_latest_network_version();
++        if (app_config && !app_config->get_bool("installed_networking")) {
++            app_config->set_bool("installed_networking", true);
++            app_config->save();
++        }
++    }
++
+     if (should_load_networking_plugin) {
+         // A version outside the whitelisted series (e.g. 02.03.00.62 configured by an older
+         // Orca release) must not be loaded - its ABI no longer matches this build. Fall back
