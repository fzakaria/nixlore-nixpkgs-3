From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.h5py: 2.7.1 -> 2.8.0
Date: Wed, 06 Jun 2018 20:26:39 +0000
Message-ID: <41581.rc193547621@nixpkgs.nixlore.dev>
In-Reply-To: <41581.patch.083300ef8efb@nixpkgs.nixlore.dev>
References: <41581@nixpkgs.nixlore.dev> <41581.patch.083300ef8efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41581#discussion_r193547621
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
> @@ -30,18 +30,13 @@ in buildPythonPackage rec {
>  
>    preBuild = if mpiSupport then "export CC=${mpi}/bin/mpicc" else "";
>  
> +  checkInputs = optional (isPy26 || isPy27) unittest2;

`isPy26` test is obsolete, we don't have python26 in nixpkgs anymore.
