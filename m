From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcatcher: repackage using bundlerApp
Date: Mon, 05 Nov 2018 16:26:55 +0000
Message-ID: <49104.rc230817113@nixpkgs.nixlore.dev>
In-Reply-To: <49104.rc230809853@nixpkgs.nixlore.dev>
References: <49104@nixpkgs.nixlore.dev> <49104.rc230809853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49104#discussion_r230817113
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/mailcatcher/default.nix b/pkgs/development/web/mailcatcher/default.nix
> @@ -1,29 +1,11 @@
> -{ stdenv, bundlerEnv, ruby, makeWrapper }:
> +{ lib, bundlerApp }:
>  
> -stdenv.mkDerivation rec {
> -  name = "mailcatcher-${version}";
> +bundlerApp {

@Mic92 It was introduced after many ruby apps were packaged already. Some of them are discoverable by looking at who provides "bundle" or "rspec" or "thor" for example. They're ruby tooling accidentally exposed for most of them.
I'll be hopefully able to make a PR to fix this soon
