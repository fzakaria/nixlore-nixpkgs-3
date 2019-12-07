From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLParser: Work around cross-compilation regression
Date: Sat, 07 Dec 2019 18:42:07 +0000
Message-ID: <75132.rc355137166@nixpkgs.nixlore.dev>
In-Reply-To: <75132.patch.706247fd107d@nixpkgs.nixlore.dev>
References: <75132@nixpkgs.nixlore.dev> <75132.patch.706247fd107d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75132#discussion_r355137166
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -20404,7 +20404,8 @@ let
>        url = mirror://cpan/authors/id/T/TO/TODDR/XML-Parser-2.46.tar.gz;
>        sha256 = "0pai3ik47q7rgnix9644c673fwydz52gqkxr9kxwq765j4j36cfk";
>      };
> -    patchPhase = stdenv.lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    patches = [ ../development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch ];

When the patch has no side-effect in actual use, I prefer not conditionally applying them.

One reason is that when it fails to apply in the future, it will not be seen unless tested in that particular condition.

Though, one improvement that could be done is to always apply the patch, and then apply the conditional depending on a parameter to `perl Makefile.PL` which I tried to do, but I'm not a perl developer and couldn't manage to make it take the parameter like `EXPATLIBPATH` but `ASSUME_EXPAT_IS_VALID` or something of the sort. With such a change, we would add `ASSUME_EXPAT_IS_VALID` only when the validations fail.
