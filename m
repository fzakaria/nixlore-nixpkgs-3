From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Thu, 07 May 2020 23:44:47 +0000
Message-ID: <85522.rc421856217@nixpkgs.nixlore.dev>
In-Reply-To: <85522.rc421665801@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev> <85522.rc421665801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#discussion_r421856217
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -216,508 +225,534 @@ let
>    # `self` is `_self` with overridden packages;
>    # packages in `_self` may depends on overridden packages.
>    self = (defaultOverrides _self self) // overrides;
> +
>    _self = { inherit buildRPackage; } //
> -          import ./bioc-packages.nix { inherit self; derive = deriveBioc; } //
> +          import ./bioc-packages.nix            { inherit self; derive = deriveBioc; } //

that looks like a mistake.
