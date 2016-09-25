From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: init at version 3.7
Date: Sun, 25 Sep 2016 17:15:40 +0000
Message-ID: <17975.rc80387036@nixpkgs.nixlore.dev>
In-Reply-To: <17975.patch.76195eb7ff78@nixpkgs.nixlore.dev>
References: <17975@nixpkgs.nixlore.dev> <17975.patch.76195eb7ff78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17975#discussion_r80387036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -0,0 +1,105 @@
> +{ stdenv, 
> +fetchurl, 
> +mpi,
> +openblas,
> +lapack ? null,
> +blasName ? "",

you could just set the default values directly:

```
lapack ? openblas
blasName ? "openblas"
lapackName ? "openblas"
```
