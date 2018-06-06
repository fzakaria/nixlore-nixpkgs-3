From: "nalimilan" <nalimilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Wed, 06 Jun 2018 10:10:29 +0000
Message-ID: <41499.rc193360992@nixpkgs.nixlore.dev>
In-Reply-To: <41499.rc193341325@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev> <41499.rc193341325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#discussion_r193360992
X-GitHub-Login: nalimilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/0.7.nix b/pkgs/development/compilers/julia/0.7.nix
> @@ -0,0 +1,200 @@
> [...]
> +      "JULIA_CPU_TARGET=${cpuTarget}"
> +      "PREFIX=$(out)"
> +      "prefix=$(out)"
> +      "SHELL=${stdenv.shell}"
> +
> +      "USE_SYSTEM_BLAS=1"
> +      "USE_BLAS64=${if openblas.blas64 then "1" else "0"}"
> +      "LIBBLAS=-lopenblas"

I'm not sure but `USE_THREAD=1` might be needed too. It's easy to check: if you run a linear algebra operation on a large matrix, more than 1 CPU will be used if threads are enabled.

FWIW, the Fedora package builds three variants of OpenBLAS: one without threads, one with threads, one with OpenMP. https://src.fedoraproject.org/rpms/openblas/blob/master/f/openblas.spec
