From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Thu, 10 Dec 2026 15:35:22 +0000
Message-ID: <596488.c7591308741@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7591308741
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153522.TwJHHcqfpqayOg6FKeQOdiO_8JuWD-CsgONVlhtwmbE@z>

@reckenrode 

I'm unable to build the package on my end if the CRT stuff is dropped. My repro:

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/master";

  outputs =
    { nixpkgs, ... }:
    {
      packages = nixpkgs.lib.genAttrs [ "aarch64-darwin" "aarch64-linux" ] (system: {
        # The PR's fex-dlls package.nix, minus the _isdigit_l/_isxdigit_l postPatch
        default = nixpkgs.legacyPackages.${system}.pkgsCross.mingw-ucrt-aarch64.callPackage ./package.nix { };
      });
    };
}
```

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  symlinkJoin,
  pkgsCross,
  windows,
  cmake,
  ninja,
  python3,
  nix-update-script,
}:

let
  version = "2612";

  dlls = {
    aarch64 = "wow64fex";
    arm64ec = "arm64ecfex";
  };

  meta = {
    description = "FEX x86 emulator DLLs for ARM64 Wine (libarm64ecfex.dll and libwow64fex.dll)";
    homepage = "https://fex-emu.com/";
    changelog = "https://github.com/FEX-Emu/FEX/releases/tag/FEX-${version}";
    license = lib.licenses.mit;
    sourceProvenance = [ lib.sourceTypes.fromSource ];
    maintainers = with lib.maintainers; [ fractuscontext ];
  };
in
if !stdenv.hostPlatform.isWindows then
  symlinkJoin {
    pname = "fex-dlls";
    inherit version;

    paths = [
      pkgsCross.mingw-ucrt-aarch64.fex-dlls
      pkgsCross.mingw-ucrt-arm64ec.fex-dlls
    ];

    strictDeps = true;
    __structuredAttrs = true;

    passthru.updateScript = nix-update-script {
      extraArgs = [
        "--version-regex"
        "^FEX-(\\d+(?:\\.\\d+)?)$"
      ];
    };

    meta = meta // {
      platforms = [
        "aarch64-darwin"
        "aarch64-linux"
      ];
    };
  }
else
  stdenv.mkDerivation (finalAttrs: {
    pname = "fex-dlls";
    inherit version;

    src = fetchFromGitHub {
      owner = "FEX-Emu";
      repo = "FEX";
      tag = "FEX-${finalAttrs.version}";
      hash = "sha256-Qd4CPEhiAU6OQkAxVpc0/tcEn+C+9/RjCiXufiFWKtI=";

      leaveDotGit = true;
      postFetch = ''
        cd $out
        git reset
        git submodule update --init --depth 1 \
          External/Vulkan-Headers \
          External/drm-headers \
          External/fmt \
          External/range-v3 \
          External/rpmalloc \
          External/unordered_dense \
          External/vixl \
          External/xxhash \
          Source/Common/cpp-optparse
        find . -name .git -print0 | xargs -0 rm -rf
        rm -r External/vixl/src/aarch32 External/vixl/test
      '';
    };

    postPatch = ''
      substituteInPlace FEXCore/include/git_version.h.in \
        --replace-fail "@GIT_HASH_ARRAY@" "" \
        --replace-fail "@GIT_DESCRIBE_STRING@" "FEX-${finalAttrs.version}"

    '';

    nativeBuildInputs = [
      cmake
      ninja
      python3
    ];

    buildInputs = [ windows.pthreads ];

    strictDeps = true;
    __structuredAttrs = true;

    cmakeFlags = [
      (lib.cmakeFeature "CMAKE_DLLTOOL" "${stdenv.cc.targetPrefix}dlltool")
      (lib.cmakeFeature "CMAKE_SHARED_LINKER_FLAGS_INIT" "-static -Wl,--file-alignment=4096,/mllvm:-align-loops=1")
      (lib.cmakeFeature "CMAKE_C_STANDARD_LIBRARIES" "")
      (lib.cmakeFeature "CMAKE_CXX_STANDARD_LIBRARIES" "")
      # CMake's C++20 module scan runs clang-scan-deps without cc-wrapper's include
      # paths, and FEX uses no modules
      (lib.cmakeBool "CMAKE_CXX_SCAN_FOR_MODULES" false)
      (lib.cmakeBool "FMT_MODULE" false)
      # Flags from FEX's .github/workflows/wine_build
      (lib.cmakeFeature "OVERRIDE_VERSION" "FEX-${finalAttrs.version}")
      (lib.cmakeBool "BUILD_TESTING" false)
      (lib.cmakeBool "ENABLE_LTO" false)
      (lib.cmakeBool "ENABLE_ASSERTIONS" false)
      (lib.cmakeBool "ENABLE_JEMALLOC_GLIBC_ALLOC" false)
      (lib.cmakeFeature "TUNE_ARCH" "generic")
      (lib.cmakeFeature "TUNE_CPU" "none")
      (lib.cmakeBool "RANGES_NATIVE" false)
    ];

    ninjaFlags = [ dlls.${stdenv.hostPlatform.parsed.cpu.name} ];

    installPhase = ''
      runHook preInstall
      install -Dm644 -t $out/lib/wine/aarch64-windows Bin/lib${
        dlls.${stdenv.hostPlatform.parsed.cpu.name}
      }.dll
      runHook postInstall
    '';

    meta = meta // {
      platforms = [
        "aarch64-windows"
        "arm64ec-windows"
      ];
    };
  })
```

output:
```
aarch64-w64-mingw32-ld: error: undefined symbol: __declspec(dllimport) _isxdigit_l
aarch64-w64-mingw32-ld: error: undefined symbol: __declspec(dllimport) _isdigit_l
```
