From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.{CryptCurve25519,MathGMP}: fixed build failures
Date: Tue, 18 Feb 2020 23:14:42 +0000
Message-ID: <80476.rc380992140@nixpkgs.nixlore.dev>
In-Reply-To: <80476.patch.a43d20b8b4b5@nixpkgs.nixlore.dev>
References: <80476@nixpkgs.nixlore.dev> <80476.patch.a43d20b8b4b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80476#discussion_r380992140
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3437,6 +3437,13 @@ let
>        url = mirror://cpan/authors/id/A/AJ/AJGB/Crypt-Curve25519-0.06.tar.gz;
>        sha256 = "1ir0gfxm8i7r9zyfs2zvil5jgwirl7j6cb9cm1p2kjpfnhyp0j4z";
>      };
> +    patches = [
> +      (fetchpatch {
> +        url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-perl/Crypt-Curve25519/files/Crypt-Curve25519-0.60.0-fmul-fixedvar.patch";
> +        name = "Crypt-Curve25519-0.60.0-fmul-fixedvar.patch";

Thx. Fixed.
