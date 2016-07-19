From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: Correct dependencies
Date: Tue, 19 Jul 2016 08:14:56 +0000
Message-ID: <17076.c233561873@nixpkgs.nixlore.dev>
In-Reply-To: <17076@nixpkgs.nixlore.dev>
References: <17076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17076#issuecomment-233561873
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juliendehos: I'm no expert either, but I might think about adding myself. ;-)
Actually armadillo writes its `config.hpp` file to the `~/.nix-profile/include` user-directory (which should not be edited manually), based on what is found at build-time. So I would prefer to make armadillo detect HDF5 during the cmake build phase. This will then lead to a feature-complete armadillo library (full+sparse linear algebra + hdf5 support) and thus you won't need to set any user defined flags anymore.
<strike>Having a look at the hdf5-derivation the reason for the error here is maybe due to hdf5 being compiled without szip support by default (`szip = null`).
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L1959</strike>.
The missing HDF5_z_LIBRARY seems to come from here:
https://github.com/Kitware/CMake/blob/master/Modules/FindHDF5.cmake#L664
When cmake searches for HDF5 it also searches for hdf5's dependencies. Does this mean that `zlib` should be in the `propagatedBuildInputs` of hdf5? https://github.com/NixOS/nixpkgs/blob/7475728593a49f09c4b7b959b15513aee38ab4b4/pkgs/tools/misc/hdf5/default.nix#L35

Why openblas is not found I don't know yet.
