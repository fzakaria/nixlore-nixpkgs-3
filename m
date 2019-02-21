From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Thu, 21 Feb 2019 09:23:49 +0000
Message-ID: <55358.rc258841178@nixpkgs.nixlore.dev>
In-Reply-To: <55358.patch.8b2a673354a1@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.patch.8b2a673354a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r258841178
X-GitHub-Login: dotlambda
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

I don't find `openmpi` in ther setup.py.
`petsc` can probably be dropped from here since you specify `PETSC_DIR`.
