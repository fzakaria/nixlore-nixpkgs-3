From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Hdf5
Date: Wed, 13 Apr 2016 20:24:20 +0000
Message-ID: <14622.c209631340@nixpkgs.nixlore.dev>
In-Reply-To: <14622@nixpkgs.nixlore.dev>
References: <14622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14622#issuecomment-209631340
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running `nox-review pr 14622` locally to check if it works properly.

I also have external projects that to build against that version with CMake:

``` bash
$ NIX_PATH=nixpkgs=/path/to/nixpkgs nix-build
[…]
CMake Error at /nix/store/7jsaqfrwhfrmfv2x3sjzx4rvyqgv2wmv-cmake-3.4.3/share/cmake-3.4/Modules/FindHDF5.cmake:234 (get_target_property):
  get_target_property() called with non-existent target "hdf5_cpp".
Call Stack (most recent call first):
  CMakeLists.txt:18 (find_package)


CMake Error at /nix/store/7jsaqfrwhfrmfv2x3sjzx4rvyqgv2wmv-cmake-3.4.3/share/cmake-3.4/Modules/FindPackageHandleStandardArgs.cmake:148 (message):
  Could NOT find HDF5 (missing: HDF5_LIBRARIES) (found version "1.10.0")
Call Stack (most recent call first):
  /nix/store/7jsaqfrwhfrmfv2x3sjzx4rvyqgv2wmv-cmake-3.4.3/share/cmake-3.4/Modules/FindPackageHandleStandardArgs.cmake:388 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/7jsaqfrwhfrmfv2x3sjzx4rvyqgv2wmv-cmake-3.4.3/share/cmake-3.4/Modules/FindHDF5.cmake:398 (find_package_handle_standard_args)
  CMakeLists.txt:18 (find_package)
```

I’ll try to figure out what is happening ASAP (this is not a bloker, just an informal testcase for me)
