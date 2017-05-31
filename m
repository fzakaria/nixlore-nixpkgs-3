From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Wed, 31 May 2017 21:10:30 +0000
Message-ID: <26275.rc119474878@nixpkgs.nixlore.dev>
In-Reply-To: <26275.patch.1e0866e06483@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev> <26275.patch.1e0866e06483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#discussion_r119474878
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binaryBuild.nix b/pkgs/development/compilers/rust/binaryBuild.nix
> @@ -0,0 +1,106 @@
> [...]
> +let
> +  inherit (stdenv.lib) optionalString;
> +
> +  platform = if stdenv.system == "x86_64-linux"
> +    then "x86_64-unknown-linux-gnu"
> +    else throw "missing bootstrap url for platform ${stdenv.system}";
> +
> +  bootstrapHash =

not used
