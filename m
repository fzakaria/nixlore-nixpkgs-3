From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: init at 2.0.2
Date: Thu, 13 Sep 2018 18:03:27 +0000
Message-ID: <46610.rc217480811@nixpkgs.nixlore.dev>
In-Reply-To: <46610.patch.65096c5116dd@nixpkgs.nixlore.dev>
References: <46610@nixpkgs.nixlore.dev> <46610.patch.65096c5116dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46610#discussion_r217480811
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/scalapack/default.nix b/pkgs/development/libraries/science/math/scalapack/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = [ cmake mpi liblapack blas gfortran ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://www.netlib.org/scalapack/;
> +    description = "Library of high-performance linear algebra routines for parallel distributed memory machines";
> +    license = licenses.bsdOriginal;
> +    maintainers = [ maintainers.costrouc ];

Please add `meta.platforms`.
