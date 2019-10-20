From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkl: 2019.3 -> 2019.5
Date: Sun, 20 Oct 2019 23:49:16 +0000
Message-ID: <71476.rc336805619@nixpkgs.nixlore.dev>
In-Reply-To: <71476.patch.5671f6e00ac6@nixpkgs.nixlore.dev>
References: <71476@nixpkgs.nixlore.dev> <71476.patch.5671f6e00ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71476#discussion_r336805619
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -3,41 +3,49 @@
> [...]
> +  rpm-ver = "${year}.${spot}-${rel}-${year}.${spot}-${rel}";
> +
> +  # Intel openmp uses its own versioning, but shares the spot release patch.
> +  openmp-ver = "19.0.${spot}-${rel}-19.0.${spot}-${rel}";
> +
> +in stdenvNoCC.mkDerivation {
> +  pname = "mkl";
> +  inherit version;

I moved the version subcomponents up into a let binding to avoid leaking them all into the derivation, and then added some more custom ones to avoid duplication/wordiness inside the RPM extractions.
