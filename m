From: "SibaldH" <SibaldH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.4 -> 26.3
Date: Fri, 25 Dec 2026 11:46:36 +0000
Message-ID: <597281.rc5054730744@nixpkgs.nixlore.dev>
In-Reply-To: <597281.rc4864040313@nixpkgs.nixlore.dev>
References: <597281@nixpkgs.nixlore.dev> <597281.rc4864040313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597281#discussion_r5054730744
X-GitHub-Login: SibaldH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225114636.HBIKKsgOOuY6w980bHGz_mxfTu9bGB3vbQYBY0tlP6w@z>

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -125,6 +119,7 @@ freecad-utils.makeCustomizable (
>        "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
>        (lib.cmakeBool "BUILD_DRAWING" true)
>        (lib.cmakeBool "BUILD_FLAT_MESH" true)
> +      (lib.cmakeBool "ENABLE_DEVELOPER_TESTS" false)
>        (lib.cmakeBool "INSTALL_TO_SITEPACKAGES" false)
>        (lib.cmakeBool "FREECAD_USE_PYBIND11" true)
>        (lib.cmakeBool "BUILD_QT5" false)

I built this PR, with the suggestion  `FREECAD_USE_EXTERNAL_COIN_PIVY` line added. It builds and works fine for me.

- **System:** x86_64-linux, NixOS 27.05.20261216.23bf328, Nix 2.35.6 (sandbox enabled)
- **Tested:** basis of modeling, assemblies, opened and saved projects ...
- **Problems:** None so fare

CMake finds the nixpkgs versions of both libraries:

```
-- SWIG/Pivy runtime compatibility: PASSED
-- Coin3D:                      4.0.10
-- Coin3D_Source:               external
-- pivy:                        0.6.11
-- pivy_Source:                 external
```

@srounce, could you apply the suggestion? If you're short on time, I'm happy to open a follow-up PR that keeps your authorship.
