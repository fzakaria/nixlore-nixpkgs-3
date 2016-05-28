From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: added parallel i/o support
Date: Sat, 28 May 2016 08:32:52 +0000
Message-ID: <15721.c222297260@nixpkgs.nixlore.dev>
In-Reply-To: <15721@nixpkgs.nixlore.dev>
References: <15721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15721#issuecomment-222297260
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hdf5 has the following attribute:

```
passthru = {
    mpiSupport = (mpi != null);
    inherit mpi;
  };
```

which you can use to detect whether it supports mpi or not. That way you don't need to add any parameters to the function that builds netcdf. In all-packages.nix you then have `netcdf-mpi = netcdf.override { hdf5 = hdf5-mpi;};`
