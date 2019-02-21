From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Thu, 21 Feb 2019 09:22:55 +0000
Message-ID: <55358.rc258840806@nixpkgs.nixlore.dev>
In-Reply-To: <55358.rc255295961@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.rc255295961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r258840806
X-GitHub-Login: dotlambda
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

See above for `cython`.
I don't find `mpi4py` in their [setup.py](https://bitbucket.org/petsc/petsc4py/src/6fe2748c55f524f51f93dc8d119d650fee44f9d0/setup.py).
`numpy` is in `install_requires` and should thus be propagated.
What do you infer the dependency on openssh from?
