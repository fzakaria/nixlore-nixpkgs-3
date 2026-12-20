From: "jakka" <jakka@jakka.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gdsdecomp: init at 2.7.4
Date: Sun, 20 Dec 2026 12:16:18 +0000
Message-ID: <605047.patch.8826c94c93ae@nixpkgs.nixlore.dev>
In-Reply-To: <605047@nixpkgs.nixlore.dev>
References: <605047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605047/commits/8826c94c93ae3e2ce0b5483bb6f85bb8e7fdb27a
X-GitHub-Login: justjakka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220121618.cSIuIZH66AgfViWpHoGpU0HL-aGOrr5wFKZqjlztSX4@z>

the package builds, but does not work properly
---
 pkgs/by-name/gd/gdsdecomp/deps.json           |  67 +++
 .../gd/gdsdecomp/fix-moltenvk-detection.patch |  16 +
 pkgs/by-name/gd/gdsdecomp/package.nix         | 476 ++++++++++++++++++
 3 files changed, 559 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdsdecomp/deps.json
 create mode 100644 pkgs/by-name/gd/gdsdecomp/fix-moltenvk-detection.patch
 create mode 100644 pkgs/by-name/gd/gdsdecomp/package.nix

diff --git a/pkgs/by-name/gd/gdsdecomp/deps.json b/pkgs/by-name/gd/gdsdecomp/deps.json
new file mode 100644
index 000000000000..53fb0b9cb034
--- /dev/null
+++ b/pkgs/by-name/gd/gdsdecomp/deps.json
@@ -0,0 +1,67 @@
+[
+  {
+    "pname": "ICSharpCode.Decompiler",
+    "version": "11.1.0.9782",
+    "hash": "sha256-H3bfTTUZO6TutQ/82E6uOBosSMZ/lcEQTcQGdZRIqBE="
+  },
+  {
+    "pname": "ICSharpCode.ILSpyX",
+    "version": "11.1.0.9782",
+    "hash": "sha256-S/A01G2XWJUQTkqxn0pZ6tj7tj7fkh3QIs5zw5LsrmA="
+  },
+  {
+    "pname": "K4os.Compression.LZ4",
+    "version": "1.3.8",
+    "hash": "sha256-OmT3JwO4qpkZDL7XqiFqZCyxySj64s9t+mXcN1T+IyA="
+  },
+  {
+    "pname": "Mono.Cecil",
+    "version": "0.11.6",
+    "hash": "sha256-0qI4MqqpSLqaAazEK1cm40xfmVlY8bMNRcDnxws6ctU="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.3",
+    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+  },
+  {
+    "pname": "NuGet.Common",
+    "version": "6.14.0",
+    "hash": "sha256-jDOwt3veI1GSG8CfBnf2+dJxD3E/Nmlc+vHtD4J76Ms="
+  },
+  {
+    "pname": "NuGet.Configuration",
+    "version": "6.14.0",
+    "hash": "sha256-1PN9s6fhCw3wd2260U6hQ4vG3jIvcG8GIn1oQgxMXA0="
+  },
+  {
+    "pname": "NuGet.Frameworks",
+    "version": "6.14.0",
+    "hash": "sha256-3ViM3R1ucQMEL2hQYsivT86kI6veMQK2xDsiAcFcVQk="
+  },
+  {
+    "pname": "NuGet.Packaging",
+    "version": "6.14.0",
+    "hash": "sha256-Yafbnxs3maj55bJ1oKQiZ0QkntFUzXdhorL94YEUOhY="
+  },
+  {
+    "pname": "NuGet.Versioning",
+    "version": "6.14.0",
+    "hash": "sha256-DqdOJgsphKxSvqB8b60zNPCaiLfbiu3WnUJ/90feLrY="
+  },
+  {
+    "pname": "System.Composition.AttributedModel",
+    "version": "10.0.12",
+    "hash": "sha256-0LZCoza3j7REdbJyda1q6Yby8MNOmvqHRI4otNtp3aU="
+  },
+  {
+    "pname": "System.Security.Cryptography.Pkcs",
+    "version": "6.0.4",
+    "hash": "sha256-2e0aRybote+OR66bHaNiYpF//4fCiaO3zbR2e9GABUI="
+  },
+  {
+    "pname": "System.Security.Cryptography.ProtectedData",
+    "version": "4.4.0",
+    "hash": "sha256-Ri53QmFX8I8UH0x4PikQ1ZA07ZSnBUXStd5rBfGWFOE="
+  }
+]
diff --git a/pkgs/by-name/gd/gdsdecomp/fix-moltenvk-detection.patch b/pkgs/by-name/gd/gdsdecomp/fix-moltenvk-detection.patch
new file mode 100644
index 000000000000..33a944c279cd
--- /dev/null
+++ b/pkgs/by-name/gd/gdsdecomp/fix-moltenvk-detection.patch
@@ -0,0 +1,16 @@
+diff --git a/platform/macos/detect.py b/platform/macos/detect.py
+index 227738877d..5a4bfa77d9 100644
+--- a/platform/macos/detect.py
++++ b/platform/macos/detect.py
+@@ -265,11 +265,6 @@ def configure(env: "SConsEnvironment"):
+ 
+             if mvk_path != "":
+                 env.Append(LINKFLAGS=["-L" + mvk_path])
+-            else:
+-                print_error(
+-                    "MoltenVK SDK installation directory not found, use 'vulkan_sdk_path' SCons parameter to specify SDK path."
+-                )
+-                sys.exit(255)
+ 
+     if len(extra_frameworks) > 0:
+         frameworks = [item for key in extra_frameworks for item in ["-framework", key]]
diff --git a/pkgs/by-name/gd/gdsdecomp/package.nix b/pkgs/by-name/gd/gdsdecomp/package.nix
new file mode 100644
index 000000000000..0e9c93190318
--- /dev/null
+++ b/pkgs/by-name/gd/gdsdecomp/package.nix
@@ -0,0 +1,476 @@
+{
+  patchelf,
+  alsa-lib,
+  writeShellScript,
+  nuget-to-json,
+  rustPlatform,
+  apple-sdk_26,
+  buildPackages,
+  darwin,
+  dbus,
+  dotnetCorePackages,
+  embree,
+  enet,
+  fetchFromGitHub,
+  fontconfig,
+  freetype,
+  gettext,
+  glib,
+  glslang,
+  graphite2,
+  harfbuzz,
+  installShellFiles,
+  lib,
+  libdecor,
+  libGL,
+  libjpeg_turbo,
+  libpulseaudio,
+  libpng,
+  libtheora,
+  libwebp,
+  libx11,
+  libxcursor,
+  libxext,
+  libxfixes,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxrender,
+  makeWrapper,
+  mbedtls,
+  miniupnpc,
+  moltenvk,
+  openxr-loader,
+  pcre2,
+  perl,
+  pkg-config,
+  recastnavigation,
+  scons,
+  sdl3,
+  speechd-minimal,
+  stdenv,
+  udev,
+  vulkan-loader,
+  cargo,
+  rustc,
+  wayland,
+  wayland-scanner,
+  withAlsa ? stdenv.hostPlatform.isLinux,
+  withDbus ? true,
+  withPlatform ? if stdenv.hostPlatform.isDarwin then "macos" else "linuxbsd",
+  withPulseaudio ? true,
+  withSpeechd ? true,
+  withUdev ? stdenv.hostPlatform.isLinux,
+  # Wayland in Godot requires X11 until upstream fix is merged
+  # https://github.com/godotengine/godot/pull/73504
+  withWayland ? stdenv.hostPlatform.isLinux,
+  withX11 ? stdenv.hostPlatform.isLinux,
+  wslay,
+  zstd,
+  zlib,
+  libvorbis,
+  libogg,
+}:
+let
+  mkSconsFlagsFromAttrSet = lib.mapAttrsToList (
+    k: v: if builtins.isString v then "${k}=${v}" else "${k}=${builtins.toJSON v}"
+  );
+
+  arch = stdenv.hostPlatform.linuxArch;
+
+  harfbuzz-raster = harfbuzz.override {
+    withRaster = true;
+    withVector = true;
+    withCairo = true;
+  };
+
+  harfbuzz-icu = harfbuzz-raster.override {
+    withIcu = true;
+    harfbuzz = harfbuzz-raster;
+  };
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0-source;
+
+  nugetDeps = ./deps.json;
+  attrs = rec {
+    # pinned gdsdecomp godot engine fork
+    src = fetchFromGitHub {
+      owner = "nikitalita";
+      repo = "godot";
+      rev = "850c331d6f9f379c2c69a77f22701918271a6fe6";
+      hash = "sha256-45uPdAFxlFEQB/dQ0URMzTsU1+dKn6EmNJHmrv9ic8k=";
+    };
+
+    godotVer = "4.7";
+
+    pname = "gdsdecomp";
+    version = "2.7.4";
+
+    gdsSrc = fetchFromGitHub {
+      owner = "GDRETools";
+      repo = "gdsdecomp";
+      tag = "v${version}";
+      hash = "sha256-BQ05pI36utrdBOFerPTNTQIpqAqJ0y0ts34+z1bk+SY=";
+    };
+
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      src = "${gdsSrc}/external/vtracer";
+      hash = "sha256-bKn+W/6hqD+5hI6fb1OIw84+TUEsnzX8R8HIoO/Ya0g=";
+    };
+
+    cargoRoot = "modules/gdsdecomp/external/vtracer";
+
+    binary = lib.concatStringsSep "." [
+      "godot"
+      withPlatform
+      "template_release"
+      arch
+    ];
+    outputs = [
+      "out"
+      "man"
+    ];
+    separateDebugInfo = true;
+
+    env = {
+      # Set the build name which is part of the version. In official downloads, this
+      # is set to 'official'. When not specified explicitly, it is set to
+      # 'custom_build'. Other platforms packaging Godot (Gentoo, Arch, Flatpack
+      # etc.) usually set this to their name as well.
+      #
+      # See also 'methods.py' in the Godot repo and 'build' in
+      # https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-method-get-version-info
+      BUILD_NAME = "nixpkgs";
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+      NIX_CFLAGS_COMPILE = toString [
+        "-I${lib.getDev harfbuzz-icu}/include/harfbuzz"
+        "-I${lib.getDev recastnavigation}/include/recastnavigation"
+      ];
+    };
+
+    prePatch = ''
+      cp -r --no-preserve=mode,ownership ${gdsSrc} modules/gdsdecomp
+    '';
+
+    patches = lib.optional (stdenv.hostPlatform.isDarwin) ./fix-moltenvk-detection.patch;
+
+    postPatch = ''
+      # gdsdecomp cli arguments patch
+      patch -p1 main/main.cpp ${gdsSrc}/patches/main-cli-parse-inject.patch
+      # this stops scons from hiding e.g. NIX_CFLAGS_COMPILE
+      perl -pi -e '{ $r += s:(env = Environment\(.*):\1\nenv["ENV"] = os.environ: } END { exit ($r != 1) }' SConstruct
+    ''
+    + lib.optionalString (libGL != null) ''
+      substituteInPlace thirdparty/glad/egl.c \
+        --replace-fail \
+          'static const char *NAMES[] = {"libEGL.so.1", "libEGL.so"}' \
+          'static const char *NAMES[] = {"${lib.getLib libGL}/lib/libEGL.so"}'
+
+      substituteInPlace thirdparty/glad/gl.c \
+        --replace-fail \
+          'static const char *NAMES[] = {"libGLESv2.so.2", "libGLESv2.so"}' \
+          'static const char *NAMES[] = {"${lib.getLib libGL}/lib/libGLESv2.so"}' \
+
+      substituteInPlace thirdparty/glad/gl{,x}.c \
+        --replace-fail \
+          '"libGL.so.1"' \
+          '"${lib.getLib libGL}/lib/libGL.so"'
+    ''
+    + ''
+      substituteInPlace thirdparty/volk/volk.c \
+        --replace-fail \
+          'dlopen("libvulkan.so.1"' \
+          'dlopen("${lib.getLib vulkan-loader}/lib/libvulkan.so"'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin (
+      ''
+        substituteInPlace platform/macos/export/export_plugin.cpp \
+          --replace-fail \
+            /usr/bin/codesign \
+            '${lib.getExe' darwin.sigtool "sigtool"}'
+      ''
+      # https://github.com/godotengine/godot/issues/107199
+      + lib.optionalString (lib.versionAtLeast version "4.5") ''
+        substituteInPlace drivers/metal/SCsub \
+          --replace-fail \
+            'env_metal.Append(CCFLAGS=["-fmodules", "-fcxx-modules"])' \
+            ""
+      ''
+    );
+
+    preConfigure = ''
+      # gdsdecomp dotnet deps
+      dotnet restore modules/gdsdecomp/godot-mono-decomp/GodotMonoDecomp/GodotMonoDecomp.csproj
+      dotnet restore modules/gdsdecomp/godot-mono-decomp/GodotMonoDecompNativeAOT/GodotMonoDecompNativeAOT.csproj
+    '';
+
+    preBuild = ''
+      # setting gdre version
+      echo '#define GDRE_VERSION "${version}"' > modules/gdsdecomp/utility/gdre_version.gen.h
+      substituteInPlace modules/gdsdecomp/SCsub \
+        --replace-fail \
+          'write_version_header(os.path.join(MODULE_DIR, "utility", "gdre_version.gen.h"))' \
+          ""
+    ''
+    +
+      # darwin needs $HOME/.cache/clang/ModuleCache.
+      lib.optionalString stdenv.hostPlatform.isDarwin ''
+        export HOME=$(mktemp -d)
+      '';
+
+    # From .vscode/tasks.json.template build action
+    sconsFlags = mkSconsFlagsFromAttrSet (
+      {
+        production = true; # Set defaults to build Godot for use in production
+        target = "template_release";
+        disable_path_overrides = false;
+        ignore_godot_branch_check = true;
+        platform = withPlatform;
+        debug_symbols = true;
+        module_text_server_fb_enabled = true;
+        minizip = true;
+        optimize = "size";
+        deprecated = true;
+        use_lto = true;
+        use_volk = false;
+        accesskit = false;
+        no_editor_splash = true;
+        fontconfig = true;
+        module_camera_enabled = false;
+        module_mobile_vr_enabled = false;
+        module_upnp_enabled = false;
+        module_websocket_enabled = false;
+        module_csg_enabled = true;
+        module_gridmap_enabled = true;
+        disable_3d = false;
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        builtin_freetype = false;
+        builtin_libpng = false;
+        builtin_zlib = false;
+        builtin_libwebp = false;
+        builtin_libvorbis = false;
+        builtin_libogg = false;
+        builtin_zstd = false;
+        builtin_sdl = false;
+        builtin_graphite = false;
+        builtin_glslang = false;
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+
+        builtin_freetype = true;
+        builtin_libpng = true;
+        builtin_zlib = true;
+        builtin_libwebp = true;
+        builtin_libvorbis = true;
+        builtin_libogg = true;
+      }
+    );
+
+    enableParallelBuilding = true;
+
+    strictDeps = true;
+
+    propagatedSandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      (allow file-read* (subpath "/System/Library/CoreServices/SystemAppearance.bundle"))
+    '';
+
+    depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      buildPackages.stdenv.cc
+      pkg-config
+    ];
+
+    buildInputs = [
+      libogg
+      libvorbis
+      zlib
+      libpng
+      embree
+      enet
+      freetype
+      glslang
+      graphite2
+      libtheora
+      libwebp
+      mbedtls
+      miniupnpc
+      openxr-loader
+      pcre2
+      recastnavigation
+      wslay
+      zstd
+      libjpeg_turbo
+      sdl3
+      makeWrapper
+      vulkan-loader
+      fontconfig
+    ]
+    ++ dotnet-sdk.packages
+    ++ lib.optional withAlsa alsa-lib
+    ++ lib.optional (withX11 || withWayland) libxkbcommon
+    ++ lib.optionals withX11 [
+      libx11
+      libxcursor
+      libxext
+      libxfixes
+      libxi
+      libxinerama
+      libxrandr
+      libxrender
+    ]
+    ++ lib.optionals withWayland [
+      libdecor
+      wayland
+    ]
+    ++ lib.optionals withDbus [ dbus ]
+    ++ lib.optional withPulseaudio libpulseaudio
+    ++ lib.optionals withSpeechd [
+      speechd-minimal
+      glib
+    ]
+    ++ lib.optional withUdev udev
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_26
+      moltenvk
+      harfbuzz-icu
+    ];
+
+    nativeBuildInputs = [
+      gettext
+      installShellFiles
+      perl
+      pkg-config
+      scons
+      cargo
+      rustc
+      dotnet-sdk
+    ]
+    ++ [ rustPlatform.cargoSetupHook ]
+    ++ lib.optionals withWayland [ wayland-scanner ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];
+
+    # postBuild = ''
+    #   export FONTCONFIG_FILE="${
+    #     makeFontsConf {
+    #       fontDirectories = [ ];
+    #     }
+    #   }"
+    #   export LD_LIBRARY_PATH="${
+    #     lib.makeLibraryPath [
+    #       fontconfig
+    #     ]
+    #   }''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
+    #   echo "Generating Glue"
+    #   bin/${binary} --headless --generate-mono-glue modules/mono/glue
+    #   echo "Building C#/.NET Assemblies"
+    #   python modules/mono/build_scripts/build_assemblies.py --godot-output-dir bin
+    # ''
+    # # when building the mono editor, we need to build the assemblies
+    # # before generating the bundle
+    # + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    #   scons "''${sconsFlags[@]}" generate_bundle=yes
+    # '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"/{bin,libexec,lib,share}
+      cp -r bin/${binary} "$out"/libexec/
+      cp -r bin/libGodotMonoDecompNativeAOT.so "$out"/lib/
+      cp -r "${gdsSrc}"/standalone "$out"/share/gdsdecomp
+
+      cd "$out"/bin
+      makeWrapper "$out/libexec/${binary}" "$out/bin/gdsdecomp" \
+        --chdir "$out/share/gdsdecomp" \
+        --prefix LD_LIBRARY_PATH : "$out/lib"
+      cd -
+      installManPage misc/dist/linux/godot.6
+
+      mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps}
+      cp misc/dist/linux/org.godotengine.Godot.desktop \
+        "$out/share/applications/org.godotengine.Godot${lib.versions.majorMinor version}.desktop"
+
+      substituteInPlace "$out/share/applications/org.godotengine.Godot${lib.versions.majorMinor version}.desktop" \
+        --replace-fail "Exec=godot" "Exec=$out/bin/godot" \
+        --replace-fail "Godot Engine" "Godot Engine ${lib.versions.majorMinor version}"
+      ${''
+        cp misc/logo/icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"
+        cp misc/logo/icon.png "$out/share/icons/godot.png"
+      ''}
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p "$out"/Applications
+      cp -r bin/godot_macos_editor.app "$out"/Applications/GodotMono.app
+    '';
+
+    requiredSystemFeatures = [
+      # fixes: No space left on device
+      "big-parallel"
+    ];
+
+    passthru.update-deps = writeShellScript "fetch-gdsdecomp-deps" ''
+      set -euo pipefail
+      export PATH="${
+        lib.makeBinPath [
+          dotnet-sdk
+          nuget-to-json
+        ]
+      }:$PATH"
+
+      tmp=$(mktemp -d)
+      trap 'rm -rf "$tmp"' EXIT
+
+      cp -r ${src} "$tmp/src" 1>&2
+      chmod -R +w "$tmp/src"
+      # Key: copy gdsdecomp module into the source tree
+      cp -r ${gdsSrc} "$tmp/src/modules/gdsdecomp" 1>&2
+      chmod -R +w "$tmp/src/modules/gdsdecomp"
+      cd "$tmp/src"
+
+      # Apply the same patches as the build
+      patch -p1 main/main.cpp ${gdsSrc}/patches/main-cli-parse-inject.patch 1>&2
+
+      # Restore gdsdecomp's godot-mono-decomp projects
+      for proj in \
+        modules/gdsdecomp/godot-mono-decomp/GodotMonoDecomp/GodotMonoDecomp.csproj \
+        modules/gdsdecomp/godot-mono-decomp/GodotMonoDecompNativeAOT/GodotMonoDecompNativeAOT.csproj
+      do
+        if [ -f "$proj" ]; then
+          dotnet restore --packages "$tmp/nuget_pkgs" "$proj" 1>&2
+        else
+          echo "WARN: project not found: $proj" >&2
+        fi
+      done
+
+      # Emit only the JSON on stdout
+      nuget-to-json "$tmp/nuget_pkgs"
+    '';
+
+    meta = {
+      changelog = "https://github.com/godotengine/godot/releases/tag/${version}";
+      description = "Free and Open Source 2D and 3D game engine";
+      homepage = "https://godotengine.org";
+      license = lib.licenses.mit;
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+        "aarch64-darwin"
+      ];
+      mainProgram = "godot";
+    };
+
+  };
+in
+stdenv.mkDerivation (
+  dotnetCorePackages.addNuGetDeps {
+    inherit nugetDeps;
+    overrideFetchAttrs = old: rec {
+      runtimeIds = map (system: dotnetCorePackages.systemToDotnetRid system) old.meta.platforms;
+      buildInputs =
+        old.buildInputs
+        ++ lib.concatLists (lib.attrValues (lib.getAttrs runtimeIds dotnet-sdk.targetPackages));
+    };
+  } attrs
+)
