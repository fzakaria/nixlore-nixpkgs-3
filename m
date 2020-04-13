From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Use qt5's mkDerivation in packages that otherwise crash
Date: Mon, 13 Apr 2020 15:37:04 +0000
Message-ID: <84673.rc407543073@nixpkgs.nixlore.dev>
In-Reply-To: <84673.patch.a0a076b8570e@nixpkgs.nixlore.dev>
References: <84673@nixpkgs.nixlore.dev> <84673.patch.a0a076b8570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84673#discussion_r407543073
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchgit, qtbase, qmake, makeWrapper, qtscript, flex, bison, qtdeclarative }:
> +{ mkDerivation, lib, stdenv, fetchgit, qtbase, qmake, makeWrapper, qtscript, flex, bison, qtdeclarative }:

There's no other uses of `stdenv` in this function, so I guess it could be dropped from the arguments?

Or should it use `stdenv.lib` instead of the `lib` argument?
