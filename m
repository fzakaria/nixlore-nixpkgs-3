From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] xSDK initialize libraries for the exascale computing project
Date: Tue, 16 Apr 2019 17:32:50 +0000
Message-ID: <59714.rc275912350@nixpkgs.nixlore.dev>
In-Reply-To: <59714.rc275903042@nixpkgs.nixlore.dev>
References: <59714@nixpkgs.nixlore.dev> <59714.rc275903042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59714#discussion_r275912350
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/hypre/default.nix b/pkgs/development/libraries/science/math/hypre/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  buildInputs = [ mpi gfortran cmake ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/hypre-space/hypre;
> +    description = "Library for preconditioners and solvers featuring multigrid methods for the solution of large, sparse linear systems of equations";
> +    license = licenses.lgpl2;

I usually just look at github repo, it has automatic detection that works most of the times. This time I had to actually look in the README files. So, yes, it is a manual process for me. I think debian might have some tooling to do this automatically.
