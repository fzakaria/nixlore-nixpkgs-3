From: "jakka" <jakka@jakka.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gdsdecomp: init at 2.7.4
Date: Sun, 20 Dec 2026 12:16:18 +0000
Message-ID: <605047.patch.bf6835c109b1@nixpkgs.nixlore.dev>
In-Reply-To: <605047@nixpkgs.nixlore.dev>
References: <605047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605047/commits/bf6835c109b13a2afa3d4e9d90b8fd02f97deda3
X-GitHub-Login: justjakka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220121618.ayvq3JoC5FUgjhSjeLL27aqIZPjwWc64-mqPkvjo_xw@z>

---
 pkgs/by-name/gd/gdsdecomp/deps.json           |  67 +++
 .../gd/gdsdecomp/fix-moltenvk-detection.patch |  16 +
 pkgs/by-name/gd/gdsdecomp/icon.png            | Bin 0 -> 11797 bytes
 pkgs/by-name/gd/gdsdecomp/package.nix         | 452 ++++++++++++++++++
 4 files changed, 535 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdsdecomp/deps.json
 create mode 100644 pkgs/by-name/gd/gdsdecomp/fix-moltenvk-detection.patch
 create mode 100644 pkgs/by-name/gd/gdsdecomp/icon.png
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
diff --git a/pkgs/by-name/gd/gdsdecomp/icon.png b/pkgs/by-name/gd/gdsdecomp/icon.png
new file mode 100644
index 0000000000000000000000000000000000000000..805244af0dc58c0073c351c0b65702f29a106fc6
GIT binary patch
literal 11797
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
L`njxgN@xNA(Ve^1

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/gd/gdsdecomp/package.nix b/pkgs/by-name/gd/gdsdecomp/package.nix
new file mode 100644
index 000000000000..11c40e1af2e7
--- /dev/null
+++ b/pkgs/by-name/gd/gdsdecomp/package.nix
@@ -0,0 +1,452 @@
+{
+  stdenv,
+  lib,
+  buildPackages,
+  fetchFromGitHub,
+  nuget-to-json,
+  writeShellScript,
+
+  # nativeBuildInputs
+  gettext,
+  installShellFiles,
+  perl,
+  pkg-config,
+  cargo,
+  rustPlatform,
+  rustc,
+  scons,
+
+  wayland-scanner,
+
+  darwin,
+
+  # buildInputs
+  embree,
+  enet,
+  fontconfig,
+  freetype,
+  glslang,
+  graphite2,
+  libjpeg_turbo,
+  libogg,
+  libpng,
+  libtheora,
+  libvorbis,
+  libwebp,
+  makeWrapper,
+  mbedtls,
+  openxr-loader,
+  pcre2,
+  recastnavigation,
+  sdl3,
+  vulkan-loader,
+  wslay,
+  zlib,
+  zstd,
+
+  dotnetCorePackages,
+
+  dbus,
+  libdecor,
+  libx11,
+  libxcursor,
+  libxext,
+  libxfixes,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxrender,
+  wayland,
+
+  apple-sdk_26,
+  harfbuzz,
+  moltenvk,
+
+  libGL,
+
+  withPlatform ? if stdenv.hostPlatform.isDarwin then "macos" else "linuxbsd",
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
+
+  attrs = rec {
+    # pinned gdsdecomp godot engine fork
+    src = fetchFromGitHub {
+      owner = "nikitalita";
+      repo = "godot";
+      rev = "850c331d6f9f379c2c69a77f22701918271a6fe6";
+      hash = "sha256-45uPdAFxlFEQB/dQ0URMzTsU1+dKn6EmNJHmrv9ic8k=";
+    };
+
+    godotVer = "4.8";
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
+      "editor"
+      arch
+    ];
+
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
+      + ''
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
+    sconsFlags = mkSconsFlagsFromAttrSet (
+      {
+        production = true; # Set defaults to build Godot for use in production
+        target = "editor";
+        platform = withPlatform;
+
+        use_lto = true;
+        ccflags = "-fno-strict-aliasing";
+        # on darwin: ld: unknown option: --build-id
+        linkflags = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-Wl,--build-id";
+
+        # template_release does not have path overrides
+        disable_path_overrides = false;
+        # disable gdsdecomp branch checker
+        ignore_godot_branch_check = true;
+
+        no_editor_splash = true;
+        debug_symbols = true;
+        module_text_server_fb_enabled = true;
+        minizip = true;
+        deprecated = true;
+        fontconfig = true;
+        module_gridmap_enabled = true;
+        disable_3d = false;
+        # keeping dbus for desktop portals
+        dbus = true;
+
+        # disable unneeded modules
+        use_volk = false;
+        accesskit = false;
+        module_camera_enabled = false;
+        module_mobile_vr_enabled = false;
+        module_upnp_enabled = false;
+        module_websocket_enabled = false;
+        module_csg_enabled = true;
+        alsa = false;
+        pulseaudio = false;
+        speechd = false;
+        touch = false;
+        udev = false;
+        module_mono_enabled = false;
+
+        # force libraries in nixpkgs
+        builtin_glslang = false;
+        builtin_graphite = false;
+        builtin_sdl = false;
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
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        wayland = true;
+        x11 = true;
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isDarwin { generate_bundle = "yes"; }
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
+      embree
+      enet
+      fontconfig
+      freetype
+      glslang
+      graphite2
+      libjpeg_turbo
+      libogg
+      libpng
+      libtheora
+      libvorbis
+      libwebp
+      makeWrapper
+      mbedtls
+      openxr-loader
+      pcre2
+      recastnavigation
+      sdl3
+      vulkan-loader
+      wslay
+      zlib
+      zstd
+    ]
+    ++ dotnet-sdk.packages
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      dbus
+      libdecor
+      libx11
+      libxcursor
+      libxext
+      libxfixes
+      libxi
+      libxinerama
+      libxkbcommon
+      libxrandr
+      libxrender
+      wayland
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_26
+      harfbuzz-icu
+      moltenvk
+    ];
+
+    nativeBuildInputs = [
+      cargo
+      dotnet-sdk
+      gettext
+      installShellFiles
+      perl
+      pkg-config
+      rustc
+      scons
+    ]
+    ++ [ rustPlatform.cargoSetupHook ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ wayland-scanner ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];
+
+    postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      scons "''${sconsFlags[@]}" generate_bundle=yes
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"/{bin,libexec,lib,share}
+      cp -r bin/${binary} "$out"/libexec/
+      cp -r bin/libGodotMonoDecompNativeAOT.so "$out"/lib/
+      cp -r --no-preserve=mode,ownership "${gdsSrc}"/standalone "$out"/share/gdsdecomp
+
+      "$out/libexec/${binary}" --headless --path "$out/share/gdsdecomp" --import
+
+      cd "$out"/bin
+      makeWrapper "$out/libexec/${binary}" "$out/bin/gdsdecomp" \
+        --chdir "$out/share/gdsdecomp" \
+        --prefix LD_LIBRARY_PATH : "$out/lib" \
+        --prefix PATH : "${dotnet-sdk}/bin" \
+        --set DOTNET_ROOT "${dotnet-sdk}/share/dotnet"
+
+      cd -
+
+      mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps}
+
+      cp ${gdsSrc}/icons/RELogoBig.svg "$out/share/icons/hicolor/scalable/apps/gdsdecomp.svg"
+      cp ${./icon.png} "$out/share/icons/gdsdecomp.png"
+
+      install -Dm644 /dev/stdin "$out/share/applications/gdsdecomp.desktop" <<EOF
+      [Desktop Entry]
+      Name=Godot RE Tools
+      Comment=Godot reverse engineering tools
+      Keywords=game development;development;IDE;game engine;
+      Exec=$out/bin/gdsdecomp
+      Icon=gdsdecomp
+      Terminal=false
+      Type=Application
+      Categories=Development;IDE;
+      EOF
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
+      cp -r ${gdsSrc} "$tmp/gdsdecomp"
+      chmod -R +w "$tmp/gdsdecomp"
+      cd "$tmp/gdsdecomp"
+
+      dotnet restore --packages "$tmp/nuget_pkgs" \
+        godot-mono-decomp/GodotMonoDecomp/GodotMonoDecomp.csproj
+      dotnet restore --packages "$tmp/nuget_pkgs" \
+        godot-mono-decomp/GodotMonoDecompNativeAOT/GodotMonoDecompNativeAOT.csproj
+
+      nuget-to-json "$tmp/nuget_pkgs"
+    '';
+
+    meta = {
+      homepage = "https://github.com/GDRETools/gdsdecomp";
+      description = "Godot reverse engineering tools";
+      license = lib.licenses.mit;
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+        "aarch64-darwin"
+      ];
+      mainProgram = "gdsdecomp";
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
