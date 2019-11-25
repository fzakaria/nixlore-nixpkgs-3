From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] stdenv, haskell: bonafied GHCJS cross compilation without stdenv.cc
Date: Mon, 25 Nov 2019 14:04:21 +0000
Message-ID: <74090.rc350200961@nixpkgs.nixlore.dev>
In-Reply-To: <74090.rc350177918@nixpkgs.nixlore.dev>
References: <74090@nixpkgs.nixlore.dev> <74090.rc350177918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74090#discussion_r350200961
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -144,7 +144,7 @@ let
>          substituteInPlace "$out"/lib/perl5/*/*/Config_heavy.pl \
>            --replace "${libcInc}" /no-such-path \
>            --replace "${
> -              if stdenv.cc.cc or null != null then stdenv.cc.cc else "/no-such-path"
> +              if stdenv.hasCC then stdenv.cc.cc else "/no-such-path"

I agree eventually, but trying to avoid a mass rebuild for now :)
