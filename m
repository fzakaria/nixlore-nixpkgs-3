From: "nalimilan" <nalimilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Wed, 06 Jun 2018 09:01:55 +0000
Message-ID: <41499.rc193341325@nixpkgs.nixlore.dev>
In-Reply-To: <41499.r126287247@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev> <41499.r126287247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#discussion_r193341325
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

Do you know is this is the threaded OpenBLAS? I'm asking because I remember it wasn't completely obvious which library to use when I created the Fedora package.
