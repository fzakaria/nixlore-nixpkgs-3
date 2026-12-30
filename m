From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages_10.hipblas: enable __structuredAttrs and strictDeps
Date: Wed, 30 Dec 2026 23:57:55 +0000
Message-ID: <609130.c8238654771@nixpkgs.nixlore.dev>
In-Reply-To: <609130@nixpkgs.nixlore.dev>
References: <609130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609130#issuecomment-8238654771
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230235755.fKLBPFxmXTCh2calrxvrqzuZPK2pmf2iSUCXbxoUfsg@z>

```sh
nix-build -E '{ remote }:
  let
    parts = builtins.split ":" remote;
    owner = builtins.elemAt parts 0;
    branch = builtins.elemAt parts 2;
    pkgs = import (fetchTarball {
      url = "https://github.com/${owner}/nixpkgs/archive/${branch}.tar.gz";
    }) { };
  in with pkgs; rocmPackages_10.hipblas' --argstr 'remote' 'GaetanLepage:hipblas-cleanup'
```
```
CMake Warning (deprecated) at CMakeLists.txt:23 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
This warning is for project developers.  Use -Wno-author or -Wno-deprecated
to suppress it.

-- The CXX compiler identification is Clang 23.0.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/cwy5g4jvqgkxnyn1ny3b96ik8qz7mbsw-clr-10.0/bin/amdclang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) (Required
  is at least version "3.9")
Call Stack (most recent call first):
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindPython/Support.cmake:4450 (find_package_handle_standard_args)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FindPython3.cmake:727 (include)
  CMakeLists.txt:47 (find_package)


-- Configuring incomplete, errors occurred!
```
