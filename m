From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Tue, 30 Oct 2018 18:21:50 +0000
Message-ID: <46667.rc229429506@nixpkgs.nixlore.dev>
In-Reply-To: <46667.rc228067765@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev> <46667.rc228067765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r229429506
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -366,6 +366,14 @@ in {
>  
>    hdmedians = callPackage ../development/python-modules/hdmedians { };
>  
> +  hoomd-blue = callPackage ../applications/science/molecular-dynamics/hoomd-blue {
> +    inherit python;
> +  };
> +
> +  hoomd-blue-mpi = (self.hoomd-blue.override {

Fixed. I have droped hoomd-blue-mpi from attributes.
