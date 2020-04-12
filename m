From: "invokesus" <invokesus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.PDL and dep
Date: Sun, 12 Apr 2020 07:23:53 +0000
Message-ID: <85013.rc407158900@nixpkgs.nixlore.dev>
In-Reply-To: <85013.rc407131086@nixpkgs.nixlore.dev>
References: <85013@nixpkgs.nixlore.dev> <85013.rc407131086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85013#discussion_r407158900
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14747,6 +14762,52 @@ let
> [...]
> +    buildInputs = [ DevelChecklib TestDeep TestException TestWarn ] ++
> +                  (with pkgs; [ gsl freeglut xorg.libXmu xorg.libXi ]);
> +
> +    propagatedBuildInputs = [
> +      AstroFITSHeader
> +      ConvertUU
> +      ExtUtilsF77
> +      FileMap

As I mention above, this needs #84600 to be merged first. :)
