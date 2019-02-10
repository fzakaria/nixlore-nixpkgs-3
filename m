From: "jamtrott" <jamtrott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Sun, 10 Feb 2019 13:26:14 +0000
Message-ID: <55358.rc255337533@nixpkgs.nixlore.dev>
In-Reply-To: <55358.rc255295961@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.rc255295961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r255337533
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/petsc4py/default.nix b/pkgs/development/python-modules/petsc4py/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    python
> +    cython
> +    numpy
> +    petsc
> +    openmpi
> +    openssh
> +    mpi4py
> +  ];

Hi @dotlambda, thank you for your comments. I admit that I'm not sure about buildInputs versus propagatedBuildInputs. Do you have any suggestions or guidelines for determining which packages should be propagated?

The python package is not needed, and I have removed it from the list.
