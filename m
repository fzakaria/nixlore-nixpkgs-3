From: "nalimilan" <nalimilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Wed, 06 Jun 2018 08:58:49 +0000
Message-ID: <41499.rc193340386@nixpkgs.nixlore.dev>
In-Reply-To: <41499.r126287247@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev> <41499.r126287247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#discussion_r193340386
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

You don't actually need to set CPU target if it's identical to `MARCH`. However, it would be a good idea to set it to something more fancy so that several images are built, to enable the use of recent instructions where possible (this matters a lot for scientific work). Upstream [uses this](https://github.com/JuliaCI/julia-buildbot/blob/49bde486c0412fad0969f46fb58b621f33caa744/master/inventory.py#L61-L73):
- x86: `'JULIA_CPU_TARGET="pentium4;sandybridge,-xsaveopt,clone_all" '`
- x86_64: `'JULIA_CPU_TARGET="generic;sandybridge,-xsaveopt,clone_all;haswell,-rdrnd,base(1)'`
