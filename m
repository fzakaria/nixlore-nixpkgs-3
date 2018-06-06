From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Wed, 06 Jun 2018 10:01:09 +0000
Message-ID: <41499.rc193358345@nixpkgs.nixlore.dev>
In-Reply-To: <41499.rc193340386@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev> <41499.rc193340386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#discussion_r193358345
X-GitHub-Login: nico202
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

@7c6f434c I've taken it from your commit, do you know why/if it's still required? I don't like messing with this because years back I had non-deterministic builds (because of SSE2 optimizations https://github.com/NixOS/nixpkgs/issues/13662)
