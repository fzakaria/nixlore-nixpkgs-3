From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Thu, 25 Oct 2018 07:53:57 +0000
Message-ID: <46667.rc228067542@nixpkgs.nixlore.dev>
In-Reply-To: <46667.patch.ae66a9244b28@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev> <46667.patch.ae66a9244b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r228067542
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -366,6 +366,14 @@ in {
>  
>    hdmedians = callPackage ../development/python-modules/hdmedians { };
>  
> +  hoomd-blue = callPackage ../applications/science/molecular-dynamics/hoomd-blue {

Python packages need to live under `pkgs/development/python-modules`. If the package instead provide as well Python bindings, then the version in `all-packages.nix` needs to be overridden and `toPythonModule` should be used. Using `stdenv.mkDerivation` directly in `python-packages.nix` is not permitted.
