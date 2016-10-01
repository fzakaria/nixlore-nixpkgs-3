From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: 1.2.9 -> 1.3.0
Date: Sat, 01 Oct 2016 12:02:17 +0000
Message-ID: <19009.rc81449020@nixpkgs.nixlore.dev>
In-Reply-To: <19009.rc81446528@nixpkgs.nixlore.dev>
References: <19009@nixpkgs.nixlore.dev> <19009.rc81446528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19009#discussion_r81449020
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cpp-ethereum/default.nix b/pkgs/applications/misc/cpp-ethereum/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1fxgpqhmjhpv0zzs1m3yf9h8mh25dqpa7pmcfy7f9qiqpfdr4zq9";
>    };
>  
> -  cmakeFlags = with stdenv.lib; concatStringsSep " " ([ "-DCMAKE_BUILD_TYPE=Release" ] ++ extraCmakeFlags);
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" extraCmakeFlags ];

The default option provided by Nix gets overridden in this case assuming the `nix-env` version is `1.11.4`. The source file `cmake/EthOptions.cmake` contains the following code in the definition of `macro(configure_project)`:

``` cmake
if (NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE "RelWithDebInfo" CACHE STRING
    "Choose the type of build, options are: Debug Release RelWithDebInfo MinSizeRel." FORCE)
endif()
```

If the string `"-DCMAKE_BUILD_TYPE=Release"` in the `cmakeFlags` list in `default.nix` is dropped, then the build process selects `RelWithDebInfo` and the log contains the lines:

```
------------------------------------------------------------------------
-- Configuring cpp-ethereum
------------------------------------------------------------------------
--                  CMake Version                            3.6.0
-- CMAKE_BUILD_TYPE Build type                               RelWithDebInfo
-- TARGET_PLATFORM  Target platform                          Linux
```

If the string `"-DCMAKE_BUILD_TYPE=Release"` is present, then the build log yields:

```
------------------------------------------------------------------------
-- Configuring cpp-ethereum
------------------------------------------------------------------------
--                  CMake Version                            3.6.0
-- CMAKE_BUILD_TYPE Build type                               Release
-- TARGET_PLATFORM  Target platform                          Linux
```

To verify that the resulting binaries are different, one can run:

``` bash
readelf --debug-dump=line $(readlink -f $(which eth))
```

where `eth` is one of the executables created in the `bin` directory of the `cpp_ethereum` package. For the `Release` build the output is relatively short, and in case of `RelWithDebInfo` the output is very long.
