From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Sat, 19 Dec 2026 15:36:55 +0000
Message-ID: <595036.c7869792503@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#issuecomment-7869792503
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your contribution.
> 
> I think there's some cleanup that should be done here. The `buildInputs` being added to `LD_LIBRARY_PATH` specifically seems unnecessary. Please apply this patch to your checkout. I have not tested the actual game myself, but the client loads.
> 
> ```diff
> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> index cc40083ff..f4a684571 100644
> --- a/pkgs/by-name/ni/nightcap/package.nix
> +++ b/pkgs/by-name/ni/nightcap/package.nix
> @@ -2,117 +2,126 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  cmake,
> -  lld,
> -  ninja,
> -  pkg-config,
> -  makeBinaryWrapper,
>    capstone,
> +  cmake,
>    curl,
> +  elfutils,
> +  ffmpeg,
>    fontconfig,
>    gamemode,
> -  glib,
>    glib-networking,
>    gtk4,
> -  hicolor-icon-theme,
>    libadwaita,
> -  elfutils,
> -  ffmpeg,
>    libglvnd,
>    libplacebo,
>    libpng,
>    libsecret,
> -  libsoup_3,
> -  utf8proc,
>    libyaml,
> +  makeBinaryWrapper,
>    minizip,
> +  ninja,
> +  nix-update-script,
>    nlohmann_json,
>    openssl,
> +  pkg-config,
>    sdl3,
>    sdl3-ttf,
> +  utf8proc,
> +  versionCheckHook,
> +  vulkan-loader,
>    webkitgtk_6_0,
> -  zlib,
> +  wrapGAppsHook4,
>  }:
> +
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "nightcap";
> -  version = "0.6.0";
> +  version = "0.6.1";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> 
>    src = fetchFromGitHub {
>      owner = "CoderDayton";
>      repo = "nightcap";
>      tag = "v${finalAttrs.version}";
> +    hash = "sha256-xDPISR+zL5pAPp6eC57pltserwvvl4Cer04RI85KaYk=";
>      fetchSubmodules = true;
> -    hash = "sha256-NPxKmj1cfuO6cc26ElTClMRG1WDQtJFNnXcbz3NAeNA=";
>    };
> 
> -  __structuredAttrs = true;
> -  strictDeps = true;
> -
>    nativeBuildInputs = [
>      cmake
> -    lld
> +    makeBinaryWrapper
>      ninja
>      pkg-config
> -    makeBinaryWrapper
> +    wrapGAppsHook4
>    ];
> 
>    buildInputs = [
>      capstone
>      curl
> +    elfutils
> +    ffmpeg
>      fontconfig
> -    # Loaded with dlmopen at runtime. Keeping it here also adds libgamemode.so.0
> -    # to the wrapped binaries.
> -    gamemode
> -    glib
>      glib-networking
>      gtk4
> -    hicolor-icon-theme
>      libadwaita
> -    elfutils
> -    ffmpeg
>      libglvnd
>      libplacebo
>      libpng
>      libsecret
> -    libsoup_3
> -    utf8proc
>      libyaml
>      minizip
>      nlohmann_json
>      openssl
>      sdl3
>      sdl3-ttf
> +    utf8proc
>      webkitgtk_6_0
> -    zlib
>    ];
> 
>    cmakeFlags = [
> -    "-DCMAKE_INSTALL_LIBDIR=libexec"
> -    "-DMOCKTAIL_DEFAULT_COMPATIBILITY_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_compatibility.json"
> -    "-DMOCKTAIL_DEFAULT_SIGNING_TRUST_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_signing_certificates.json"
> -    "-DMOCKTAIL_DEFAULT_DOWNLOAD_SOURCES_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_download_sources.json"
> -    "-DBUILD_TESTING=OFF"
> +    (lib.cmakeBool "BUILD_TESTING" false)
> +    (lib.cmakeBool "MOCKTAIL_BUILD_FREEBSD_SOCKET_HELPER" false)
> +    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "libexec")
> +    (lib.cmakeFeature "MOCKTAIL_DEFAULT_COMPATIBILITY_MANIFEST" "${placeholder "out"}/share/mocktail/metadata/roblox_compatibility.json")
> +    (lib.cmakeFeature "MOCKTAIL_DEFAULT_SIGNING_TRUST_MANIFEST" "${placeholder "out"}/share/mocktail/metadata/roblox_signing_certificates.json")
>    ];
> 
> -  postInstall = ''
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  postFixup = ''
>      rm $out/bin/mocktail
>      makeWrapper $out/libexec/mocktail/mocktail $out/bin/mocktail \
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
> -      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"
> -
> -    ln -s $out/bin/mocktail $out/bin/nightcap
> +      "''${gappsWrapperArgs[@]}" \
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          ffmpeg
> +          gamemode
> +          libglvnd
> +          vulkan-loader
> +        ]
> +      }
> +    ln -s mocktail $out/bin/nightcap
>    '';
> 
> +  dontWrapGApps = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
>      description = "Android x86-64 Roblox compatibility runtime for Linux";
>      homepage = "https://github.com/CoderDayton/nightcap";
>      changelog = "https://github.com/CoderDayton/nightcap/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.asl20;
> -    platforms = lib.platforms.linux;
>      maintainers = with lib.maintainers; [
>        inomish
>        coderdayton
>      ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
>      mainProgram = "mocktail";
>    };
>  })
> ```
> 
> One thing is if `mocktail` is added to nixpkgs, the wrapper here will clobber with that if the user adds both to their system config.
> 
> I also see there's a [macOS version](https://github.com/CoderDayton/nightcap-mac). Should that be included here, a separate package, or not at all?
> 
> You may also want to look into including upstream's tests behind a `doCheck` flag.

Applied diff and bumped to 0.7.0
