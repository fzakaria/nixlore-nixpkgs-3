From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10, update R packages, other fixes
Date: Fri, 08 May 2020 08:52:19 +0000
Message-ID: <85522.rc422027253@nixpkgs.nixlore.dev>
In-Reply-To: <85522.rc421666496@nixpkgs.nixlore.dev>
References: <85522@nixpkgs.nixlore.dev> <85522.rc421666496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85522#discussion_r422027253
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

Actually, the diff is unnecessarily long because you've replaced every explicit `pkgs` path with an implicit `with pkgs;` scope at the top of the attribute. There might be lots of build fixes included in the change you've submitted, but they aren't recognizable because of this noise.
