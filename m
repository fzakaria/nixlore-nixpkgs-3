From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quantum-espresso, siesta init packages for density functional theory calculations
Date: Thu, 13 Sep 2018 22:30:35 +0000
Message-ID: <46583.rc217553951@nixpkgs.nixlore.dev>
In-Reply-To: <46583@nixpkgs.nixlore.dev>
References: <46583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46583#discussion_r217553951
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/material-science/quantum-espresso/default.nix b/pkgs/applications/science/material-science/quantum-espresso/default.nix
> @@ -0,0 +1,57 @@
> +{ bash
> +, stdenv
> +, fetchurl
> +, gfortran
> +, fftw
> +, blas
> +, liblapack
> +, mpiSupport ? false, mpi ? null

Shouldn't `mpi ? null` be sufficient? You could the check if mpi is provided with `mpi != null` in the conditionals further down. Since `openmpi` is the default you could even consider replacing `mpi ? null` with just  `openmpi`.
