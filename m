From: "jamtrott" <jamtrott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Mon, 17 Jun 2019 12:48:17 +0000
Message-ID: <55358.rc294280025@nixpkgs.nixlore.dev>
In-Reply-To: <55358.rc258841178@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.rc258841178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r294280025
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/petsc4py/default.nix b/pkgs/development/python-modules/petsc4py/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    numpy
> +    openssh
> +    mpi4py
> +  ];
> +
> +  propagatedBuildInputs = [
> +    petsc
> +    openmpi

I moved `openmpi` to `nativeBuildInputs` and removed `petsc`.  The package doesn't build without `openmpi`.
