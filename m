From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nvidia-settings: find the key documentation in the XDG data directories
Date: Sun, 04 Oct 2026 15:02:17 +0000
Message-ID: <570177.patch.48874f244cab@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/48874f244cab3098109c400f86324470640ef88f
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004150217.GKOY3Wyc9-ZuNNqeO4U030yxmvI3O1BPTJNNvueMzrE@z>

The build patched the path of the application-profile key documentation into the
source, which tied the package to NixOS. The lookup now walks the XDG data
directories, so the file is found wherever the driver installs its data files,
and the module keeps linking share/nvidia into the profile, one of those
directories.
Assisted-by: omp:DeepSeek V4.1 Flash
---
 doc/release-notes/rl-2705.section.md          |  5 ++
 nixos/modules/hardware/video/nvidia.nix       |  5 ++
 pkgs/os-specific/linux/nvidia-x11/generic.nix |  4 +-
 .../nvidia-settings-xdg-data-dirs.patch       | 62 +++++++++++++++++++
 .../os-specific/linux/nvidia-x11/settings.nix | 18 +++---
 5 files changed, 83 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/nvidia-settings-xdg-data-dirs.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index c2fee745cb3e..7982043795d6 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -26,6 +26,11 @@
   `pkgs.nvidia-modprobe` is a warning alias for
   `linuxPackages.nvidiaPackages.latest.modprobe`.
 
+- `nvidia-settings` now finds its application-profile key documentation in the
+  XDG data directories instead of a path patched into the source. The NixOS
+  module links the driver's `share/nvidia` into the profile, so the file is
+  found under one of those directories.
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 651296ff07eb..9438c5f3163d 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -593,6 +593,11 @@ in
               ];
             };
           environment.systemPackages = [ nvidia_x11.bin ];
+          # `nvidia-settings` looks for its application-profile key
+          # documentation in the XDG data directories, and the driver ships it
+          # under the `bin` output. Linking it here puts it in
+          # `/run/current-system/sw/share`, which is one of them.
+          environment.pathsToLink = [ "/share/nvidia" ];
         }
 
         # X11
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index fa7e40ba41e6..61b1fb35bdd4 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -188,12 +188,12 @@ nvidiaDriver.overrideAttrs (
       settings =
         if useSettings then
           (if settings32Bit then pkgsi686Linux.callPackage else callPackage) ./settings.nix {
-            nvidia_x11 = finalAttrs.finalPackage;
             version = settingsVersion;
             hash = settingsSha256;
             withGtk2 = preferGtk2;
             withGtk3 = !preferGtk2;
-            inherit fetchFromGithubOrNvidia;
+            inherit fetchFromGithubOrNvidia useProfiles;
+            inherit (finalAttrs.meta) platforms;
           }
         else
           { };
diff --git a/pkgs/os-specific/linux/nvidia-x11/nvidia-settings-xdg-data-dirs.patch b/pkgs/os-specific/linux/nvidia-x11/nvidia-settings-xdg-data-dirs.patch
new file mode 100644
index 000000000000..6be244b516fc
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/nvidia-settings-xdg-data-dirs.patch
@@ -0,0 +1,62 @@
+--- a/src/gtk+-2.x/ctkappprofile.c
++++ b/src/gtk+-2.x/ctkappprofile.c
+@@ -3830,24 +3830,51 @@
+     }
+ }
+ 
++/* The driver installs its data files in the XDG data directories, so look the
++   file up there rather than at a fixed path. */
++static char *find_driver_data_file(const char *name)
++{
++    const char * const *data_dirs;
++    int i;
++
++    if (name == NULL) {
++        return NULL;
++    }
++
++    data_dirs = g_get_system_data_dirs();
++
++    for (i = 0; data_dirs[i] != NULL; i++) {
++        char *candidate = g_build_filename(data_dirs[i], "nvidia", name, NULL);
++
++        if (access(candidate, F_OK) != -1) {
++            return candidate;
++        }
++
++        g_free(candidate);
++    }
++
++    return NULL;
++}
++
+ static char *get_default_keys_file(const char *driver_version)
+ {
+     char *file = NULL;
+-    const char *file_noversion = "/usr/share/nvidia/nvidia-application-"
+-                                 "profiles-key-documentation";
++    char *found = NULL;
++    const char *file_noversion = "nvidia-application-profiles-key-documentation";
+ 
+     if (driver_version) {
+-        file = nvstrcat("/usr/share/nvidia/nvidia-application-profiles-",
++        file = nvstrcat("nvidia-application-profiles-",
+                         driver_version, "-key-documentation", NULL);
++        found = find_driver_data_file(file);
+     }
+ 
+-    if (file && access(file, F_OK) != -1) {
+-        return file;
+-    } else if (access(file_noversion, F_OK) != -1) {
+-        /* On some systems, this file is installed without a version number */
++    if (found == NULL) {
++        found = find_driver_data_file(file_noversion);
++    }
+ 
++    if (found != NULL) {
+         free(file);
+-        return nvstrdup(file_noversion);
++        return found;
+     } else {
+         char *expected_file_paths;
+         const char *version_missing_error_str;
diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index 1f3995adf29f..a1e56bcccc21 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -19,10 +19,11 @@
   libglvnd,
   wrapGAppsHook3,
   addDriverRunpath,
-  nvidia_x11,
-  versionCheckHook,
+  platforms,
   version,
   hash,
+  useProfiles,
+  versionCheckHook,
   withGtk2 ? false,
   withGtk3 ? true,
 }:
@@ -37,7 +38,7 @@ let
 
   meta = {
     homepage = "https://www.nvidia.com/object/unix.html";
-    platforms = nvidia_x11.meta.platforms;
+    inherit platforms;
   };
 
   libXNVCtrl = stdenv.mkDerivation {
@@ -125,11 +126,11 @@ stdenv.mkDerivation {
           # fix wayland support for compositors that use wl_output version 4
           url = "https://github.com/NVIDIA/nvidia-settings/pull/99/commits/2e0575197e2b3247deafd2a48f45afc038939a06.patch";
           hash = "sha256-wKuO5CUTUuwYvsP46Pz+6fI0yxLNpZv8qlbL0TFkEFE=";
-        });
-
-  postPatch = lib.optionalString nvidia_x11.useProfiles ''
-    sed -i 's,/usr/share/nvidia/,${nvidia_x11.bin}/share/nvidia/,g' src/gtk+-2.x/ctkappprofile.c
-  '';
+        })
+    ++
+      # The key documentation is installed with the driver in the XDG data
+      # directories, so look it up there instead of at a fixed path.
+      lib.optional useProfiles ./nvidia-settings-xdg-data-dirs.patch;
 
   enableParallelBuilding = true;
   makeFlags = [ "NV_USE_BUNDLED_LIBJANSSON=0" ];
@@ -160,7 +161,6 @@ stdenv.mkDerivation {
     libxext
     libxxf86vm
     libvdpau
-    nvidia_x11
     dbus
     vulkan-headers
   ]
