From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdimgtools,perlPackages.DataHexdumper: init at 0.3, init at 3.001
Date: Wed, 27 Feb 2019 03:07:44 +0000
Message-ID: <55615.rc260577799@nixpkgs.nixlore.dev>
In-Reply-To: <55615.patch.749da56b0c2f@nixpkgs.nixlore.dev>
References: <55615@nixpkgs.nixlore.dev> <55615.patch.749da56b0c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55615#discussion_r260577799
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3256,6 +3256,17 @@ let
> [...]
> +  DataHexdumper = buildPerlPackage rec {
> +    name = "Data-Hexdumper-3.0001";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/D/DC/DCANTRELL/${name}.tar.gz";
> +      sha256 = "f9243cbe8affed5045fe4df505726a7a7289471e30c51ac065b3ed6ce0d1a604";
> +    };
> +    meta = {
> +      license = with stdenv.lib.licenses; [ artistic1 gpl2 ];

```suggestion
      description = "Make binary data human-readable";
      license = with stdenv.lib.licenses; [ artistic1 gpl2 ];
```
