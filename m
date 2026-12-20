From: "jakka" <jakka@jakka.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] working build
Date: Sun, 20 Dec 2026 12:16:19 +0000
Message-ID: <605047.patch.f9fa0918d4b0@nixpkgs.nixlore.dev>
In-Reply-To: <605047@nixpkgs.nixlore.dev>
References: <605047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605047/commits/f9fa0918d4b0eb148952e09094672c86a614e65b
X-GitHub-Login: justjakka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdsdecomp/package.nix | 93 ++++++++++++---------------
 1 file changed, 40 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/gd/gdsdecomp/package.nix b/pkgs/by-name/gd/gdsdecomp/package.nix
index 0e9c93190318..be29e1e1630a 100644
--- a/pkgs/by-name/gd/gdsdecomp/package.nix
+++ b/pkgs/by-name/gd/gdsdecomp/package.nix
@@ -1,5 +1,5 @@
 {
-  patchelf,
+
   alsa-lib,
   writeShellScript,
   nuget-to-json,
@@ -15,7 +15,6 @@
   fontconfig,
   freetype,
   gettext,
-  glib,
   glslang,
   graphite2,
   harfbuzz,
@@ -24,7 +23,6 @@
   libdecor,
   libGL,
   libjpeg_turbo,
-  libpulseaudio,
   libpng,
   libtheora,
   libwebp,
@@ -48,24 +46,13 @@
   recastnavigation,
   scons,
   sdl3,
-  speechd-minimal,
   stdenv,
-  udev,
   vulkan-loader,
   cargo,
   rustc,
   wayland,
   wayland-scanner,
-  withAlsa ? stdenv.hostPlatform.isLinux,
-  withDbus ? true,
   withPlatform ? if stdenv.hostPlatform.isDarwin then "macos" else "linuxbsd",
-  withPulseaudio ? true,
-  withSpeechd ? true,
-  withUdev ? stdenv.hostPlatform.isLinux,
-  # Wayland in Godot requires X11 until upstream fix is merged
-  # https://github.com/godotengine/godot/pull/73504
-  withWayland ? stdenv.hostPlatform.isLinux,
-  withX11 ? stdenv.hostPlatform.isLinux,
   wslay,
   zstd,
   zlib,
@@ -124,7 +111,7 @@ let
     binary = lib.concatStringsSep "." [
       "godot"
       withPlatform
-      "template_release"
+      "editor"
       arch
     ];
     outputs = [
@@ -220,11 +207,10 @@ let
         export HOME=$(mktemp -d)
       '';
 
-    # From .vscode/tasks.json.template build action
     sconsFlags = mkSconsFlagsFromAttrSet (
       {
         production = true; # Set defaults to build Godot for use in production
-        target = "template_release";
+        # target = "template_release";
         disable_path_overrides = false;
         ignore_godot_branch_check = true;
         platform = withPlatform;
@@ -245,8 +231,32 @@ let
         module_csg_enabled = true;
         module_gridmap_enabled = true;
         disable_3d = false;
+        alsa = false;
+        dbus = true; # Use D-Bus to handle screensaver and portal desktop settings
+        pulseaudio = false;
+        speechd = false;
+        touch = false;
+        udev = false;
+        module_mono_enabled = false;
+        ccflags = "-fno-strict-aliasing";
+        # on darwin: ld: unknown option: --build-id
+        linkflags = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-Wl,--build-id";
+
+        # libraries that aren't available in nixpkgs
+        builtin_msdfgen = true;
+        builtin_rvo2_2d = true;
+        builtin_rvo2_3d = true;
+        builtin_xatlas = true;
+
+        # using system clipper2 is currently not implemented
+        builtin_clipper2 = true;
+
+        use_sowrap = false;
+        redirect_build_objects = false; # Avoid copying build objects to output
       }
       // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        wayland = true; # Compile with Wayland support
+        x11 = true; # Compile with X11 support
         builtin_freetype = false;
         builtin_libpng = false;
         builtin_zlib = false;
@@ -259,7 +269,7 @@ let
         builtin_glslang = false;
       }
       // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-
+        generate_bundle = "yes";
         builtin_freetype = true;
         builtin_libpng = true;
         builtin_zlib = true;
@@ -308,9 +318,9 @@ let
       fontconfig
     ]
     ++ dotnet-sdk.packages
-    ++ lib.optional withAlsa alsa-lib
-    ++ lib.optional (withX11 || withWayland) libxkbcommon
-    ++ lib.optionals withX11 [
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      libxkbcommon
       libx11
       libxcursor
       libxext
@@ -319,18 +329,10 @@ let
       libxinerama
       libxrandr
       libxrender
-    ]
-    ++ lib.optionals withWayland [
       libdecor
       wayland
+      dbus
     ]
-    ++ lib.optionals withDbus [ dbus ]
-    ++ lib.optional withPulseaudio libpulseaudio
-    ++ lib.optionals withSpeechd [
-      speechd-minimal
-      glib
-    ]
-    ++ lib.optional withUdev udev
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_26
       moltenvk
@@ -348,30 +350,12 @@ let
       dotnet-sdk
     ]
     ++ [ rustPlatform.cargoSetupHook ]
-    ++ lib.optionals withWayland [ wayland-scanner ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ wayland-scanner ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];
 
-    # postBuild = ''
-    #   export FONTCONFIG_FILE="${
-    #     makeFontsConf {
-    #       fontDirectories = [ ];
-    #     }
-    #   }"
-    #   export LD_LIBRARY_PATH="${
-    #     lib.makeLibraryPath [
-    #       fontconfig
-    #     ]
-    #   }''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
-    #   echo "Generating Glue"
-    #   bin/${binary} --headless --generate-mono-glue modules/mono/glue
-    #   echo "Building C#/.NET Assemblies"
-    #   python modules/mono/build_scripts/build_assemblies.py --godot-output-dir bin
-    # ''
-    # # when building the mono editor, we need to build the assemblies
-    # # before generating the bundle
-    # + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    #   scons "''${sconsFlags[@]}" generate_bundle=yes
-    # '';
+    postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      scons "''${sconsFlags[@]}" generate_bundle=yes
+    '';
 
     installPhase = ''
       runHook preInstall
@@ -379,7 +363,10 @@ let
       mkdir -p "$out"/{bin,libexec,lib,share}
       cp -r bin/${binary} "$out"/libexec/
       cp -r bin/libGodotMonoDecompNativeAOT.so "$out"/lib/
-      cp -r "${gdsSrc}"/standalone "$out"/share/gdsdecomp
+      cp -r --no-preserve=mode,ownership "${gdsSrc}"/standalone "$out"/share/gdsdecomp
+      chmod +x -R "$out"/share/gdsdecomp
+
+      "$out/libexec/${binary}" --headless --path "$out/share/gdsdecomp" --import
 
       cd "$out"/bin
       makeWrapper "$out/libexec/${binary}" "$out/bin/gdsdecomp" \
