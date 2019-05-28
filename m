From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Tue, 28 May 2019 12:57:05 +0000
Message-ID: <56933.rc288088778@nixpkgs.nixlore.dev>
In-Reply-To: <56933.patch.dd76b3de6cf6@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev> <56933.patch.dd76b3de6cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#discussion_r288088778
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14646,6 +14646,21 @@ let
> [...]
> +    name = "Term-Shell-0.10";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/${name}.tar.gz";
> +      sha256 = "7d1f824c2db22769b60000b5b9ca2ad469c154939f9ec1cd3f0e06e9c967dda3";
> +    };
> +    buildInputs = [ ModuleBuild ];
> +    propagatedBuildInputs = [ TermReadKey TextAutoformat ];
> +    meta = {

with stdenv.lib
