From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Fri, 31 Aug 2018 03:49:05 +0000
Message-ID: <45828.rc214238733@nixpkgs.nixlore.dev>
In-Reply-To: <45828.patch.d44ff4fe7760@nixpkgs.nixlore.dev>
References: <45828@nixpkgs.nixlore.dev> <45828.patch.d44ff4fe7760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45828#discussion_r214238733
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/snakemake/default.nix b/pkgs/applications/science/misc/snakemake/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +let
> +  name = "snakemake";
> +  version = "5.2.2";
> +in python3Packages.buildPythonApplication {
> +  name = "${name}-${version}";
> +
> +  src = fetchurl {

Any reason not to use `fetchFromBitBucket` here?
