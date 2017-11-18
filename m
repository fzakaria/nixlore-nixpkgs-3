From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update HDF5 and add option to compile Fortran2003 interface
Date: Sat, 18 Nov 2017 20:24:17 +0000
Message-ID: <31781.c345468789@nixpkgs.nixlore.dev>
In-Reply-To: <31781@nixpkgs.nixlore.dev>
References: <31781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31781#issuecomment-345468789
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robertodr just copy the old version of the `pkgs/tools/misc/hdf5/default.nix` file as `pkgs/tools/misc/hdf5/1_8.nix` and add something like:

```
  hdf5_1_8 = callPackage ../tools/misc/hdf5/1.8.nix {
    gfortran = null;
    szip = null;
    mpi = null;
  };
```

in `pkgs/top-level/all-packages.nix` file next the the `hdf5` definition.

This is how I would do it. Users should then use the override mechanism to use the 1.8 branch on their systems.
