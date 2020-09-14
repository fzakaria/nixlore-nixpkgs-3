From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.PDL and dep
Date: Mon, 14 Sep 2020 16:33:52 +0000
Message-ID: <85013.rc488068628@nixpkgs.nixlore.dev>
In-Reply-To: <85013.patch.fb1ff72f7404@nixpkgs.nixlore.dev>
References: <85013@nixpkgs.nixlore.dev> <85013.patch.fb1ff72f7404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85013#discussion_r488068628
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -804,6 +804,21 @@ let
> [...]
> +  AstroFITSHeader = buildPerlModule rec {
> +    pname = "Astro-FITS-Header";
> +    version = "3.07";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/T/TJ/TJENNESS/${pname}-${version}.tar.gz";
> +      sha256 = "530d59ef0c0935f9862d187187a2d7583b12c639bb67db14f983322b161892d9";
> +    };
> +    buildInputs = [ ModuleBuild ];

`buildPerlModule` already has `ModuleBuild`

```suggestion
```
