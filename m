From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] public-inbox: init at 1.2.0
Date: Tue, 17 Dec 2019 10:29:36 +0000
Message-ID: <75799.rc358713046@nixpkgs.nixlore.dev>
In-Reply-To: <75799.patch.e4e7ad24bd47@nixpkgs.nixlore.dev>
References: <75799@nixpkgs.nixlore.dev> <75799.patch.e4e7ad24bd47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75799#discussion_r358713046
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -4721,6 +4721,19 @@ let
>      propagatedBuildInputs = [ DataCompare ];
>    };
>  
> +  DevelLeak = buildPerlPackage {
> +    pname = "Devel-Leak";
> +    version = "0.03";
> +    src = fetchurl {
> +      url = mirror://cpan/authors/id/N/NI/NI-S/Devel-Leak-0.03.tar.gz;

maybe you can use `${version}` in the url instead
