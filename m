From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Thu, 07 May 2020 17:19:15 +0000
Message-ID: <85522.rc421666496@nixpkgs.nixlore.dev>
In-Reply-To: <85522.patch.730cb6b7b6c0@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev> <85522.patch.730cb6b7b6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#discussion_r421666496
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -216,508 +225,534 @@ let
> [...]
> +    tesseract = [ self.pdftools ];
> +    TextForecast = [ self.Rpoppler ];
> +    qmix = [ self.rstantools ]; # slow compile. Use linking and rstan?
> +    cbq = [ self.rstantools ]; # slow compile. Use linking and rstan?
> +    RBesT = [ self.rstantools ]; # slow compile. Use linking and rstan?
>    };
>  
> -  packagesWithNativeBuildInputs = {

Ditto. Please make such a stylistic change in a separate PR. As it is, it's hard hard to tell what you actually changed because the diff is so long.
