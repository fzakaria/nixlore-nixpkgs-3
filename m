From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Sat, 09 Feb 2019 11:27:04 +0000
Message-ID: <55358.rc255295948@nixpkgs.nixlore.dev>
In-Reply-To: <55358.patch.8b2a673354a1@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.patch.8b2a673354a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r255295948
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/petsc4py/default.nix b/pkgs/development/python-modules/petsc4py/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    mpi4py
> +  ];
> +  checkInputs = [ pytest ];
> +
> +  meta = {
> +    description = "Python bindings for PETSc, the Portable, Extensible Toolkit for Scientific Computation";
> +    homepage = https://bitbucket.org/petsc/petsc4py;
> +    license = stdenv.lib.licenses.bsd3;

```suggestion
    license = lib.licenses.bsd3;
```
