From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Tue, 19 Nov 2019 06:49:48 +0000
Message-ID: <73151.rc347754723@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc347748981@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc347748981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347754723
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -4,7 +4,7 @@ let
>    self = with self; {
>      buildPecl = import ../build-support/build-pecl.nix {
>        inherit php;
> -      inherit (pkgs) stdenv autoreconfHook fetchurl re2c;
> +      inherit (pkgs) stdenv autoreconfHook fetchurl file re2c;

Without it, such a this error
`error: anonymous function at /home/user/works/src-nix/nixpkgs/pkgs/build-support/build-pecl.nix:1:1 called without required argument 'file', at /home/user/works/src-nix/nixpkgs/pkgs/top-level/php-packages.nix:5:17`
