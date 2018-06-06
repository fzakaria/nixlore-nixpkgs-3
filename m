From: "nalimilan" <nalimilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Wed, 06 Jun 2018 10:12:41 +0000
Message-ID: <41499.rc193361568@nixpkgs.nixlore.dev>
In-Reply-To: <41499.rc193340386@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev> <41499.rc193340386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#discussion_r193361568
X-GitHub-Login: nalimilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/0.7.nix b/pkgs/development/compilers/julia/0.7.nix
> @@ -0,0 +1,200 @@
> [...]
> +
> +  makeFlags =
> +    let
> +      arch = head (splitString "-" stdenv.system);
> +      march = { "x86_64" = "x86-64"; "i686" = "pentium4"; }."${arch}"
> +              or (throw "unsupported architecture: ${arch}");
> +      # Julia requires Pentium 4 (SSE2) or better
> +      cpuTarget = { "x86_64" = "x86-64"; "i686" = "pentium4"; }."${arch}"

Yeah, but Julia 0.7 is much more robust now, it will always use SSE2 and it will throw an error if compiler options are incorrect. Since the `JULIA_CPU_TARGET` values I posted come from upstream, they should be safe to use.
