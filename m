From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsbabel: fix darwin build
Date: Mon, 10 Apr 2017 20:49:24 +0000
Message-ID: <23572.rc110759872@nixpkgs.nixlore.dev>
In-Reply-To: <23572.patch.9561fecd02a5@nixpkgs.nixlore.dev>
References: <23572@nixpkgs.nixlore.dev> <23572.patch.9561fecd02a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23572#discussion_r110759872
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpsbabel/default.nix b/pkgs/applications/misc/gpsbabel/default.nix
> @@ -43,6 +44,8 @@ stdenv.mkDerivation rec {
>    '' + (
>      # The raymarine and gtm tests fail on i686 despite -ffloat-store.
>      if stdenv.isi686 then "rm -v testo.d/raymarine.test testo.d/gtm.test;"
> +    # The tomtom asc test fails on darwin, see PR #23572.
> +    else if stdenv.isDarwin then "rm -v testo.d/tomtom_asc.test;"

Using `lib.optionalString` here is a little bit nicer.
