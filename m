From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] public-inbox: init at 1.2.0
Date: Tue, 17 Dec 2019 10:29:45 +0000
Message-ID: <75799.rc358713119@nixpkgs.nixlore.dev>
In-Reply-To: <75799.patch.e4e7ad24bd47@nixpkgs.nixlore.dev>
References: <75799@nixpkgs.nixlore.dev> <75799.patch.e4e7ad24bd47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75799#discussion_r358713119
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -4721,6 +4721,19 @@ let
> [...]
> +    src = fetchurl {
> +      url = mirror://cpan/authors/id/N/NI/NI-S/Devel-Leak-0.03.tar.gz;
> +      sha256 = "0lkj2xwc3lhxv7scl43r8kfmls4am0b98sqf5vmf7d72257w6hkg";
> +    };
> +    meta = {
> +      description = "Utility for looking for perl objects that are not reclaimed";
> +      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ]; # According to Debian
> +    };

maybe https://metacpan.org/release/Devel-Leak as a homepage ? I can't find any better homepage
