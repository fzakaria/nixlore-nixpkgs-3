From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] stdenv, haskell: bonafied GHCJS cross compilation without stdenv.cc
Date: Mon, 25 Nov 2019 13:21:54 +0000
Message-ID: <74090.rc350177918@nixpkgs.nixlore.dev>
In-Reply-To: <74090.patch.63bd851e9554@nixpkgs.nixlore.dev>
References: <74090@nixpkgs.nixlore.dev> <74090.patch.63bd851e9554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74090#discussion_r350177918
X-GitHub-Login: ElvishJerricco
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

Why not just `optionalString` the whole `--replace` argument?
