From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: mirrors: http -> https, https before http, http before ftp
Date: Wed, 19 Dec 2018 06:46:44 +0000
Message-ID: <50560.rc242805347@nixpkgs.nixlore.dev>
In-Reply-To: <50560.rc234435332@nixpkgs.nixlore.dev>
References: <50560@nixpkgs.nixlore.dev> <50560.rc234435332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50560#discussion_r242805347
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -157,12 +157,12 @@ rec {
> [...]
>    cpan = [
> -    http://ftp.gwdg.de/pub/languages/perl/CPAN/
> -    ftp://download.xs4all.nl/pub/mirror/CPAN/
> +    https://ftp.gwdg.de/pub/languages/perl/CPAN/
> +    https://cpan.metacpan.org/
> +    https://cpan.perl.org/
>      http://ftp.tuwien.ac.at/pub/CPAN/
>      http://ftp.funet.fi/pub/CPAN/

Not really. Our binary cache, most of the sources and a good part of the internet these days are barely usable without https.
