From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.PDL and dep
Date: Fri, 17 Apr 2020 19:21:07 +0000
Message-ID: <85013.rc410423613@nixpkgs.nixlore.dev>
In-Reply-To: <85013.patch.fb1ff72f7404@nixpkgs.nixlore.dev>
References: <85013@nixpkgs.nixlore.dev> <85013.patch.fb1ff72f7404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85013#discussion_r410423613
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14747,6 +14762,52 @@ let
> [...]
>    };
>  
> +  PDL = buildPerlPackage rec {
> +    pname = "PDL";
> +    version = "2.019";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/C/CH/CHM/${pname}-${version}.tar.gz";
> +      sha256 = "51a47beedb1dd5bb4b6f6441a0ad38d4c95d7cbf3bf6b1b4c9128732ea2d77fe";

Latest PDL is maintained by ETJ https://metacpan.org/pod/PDL

```suggestion
      url = "mirror://cpan/authors/id/E/ET/ETJ/${pname}-${version}.tar.gz";
      sha256 = "1szgyivnjiqrlclvh14ccg3vyfzlnz59bjqchlcrjbkirkd3y331";
```
