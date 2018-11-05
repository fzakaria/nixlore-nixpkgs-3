From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcatcher: repackage using bundlerApp
Date: Mon, 05 Nov 2018 16:38:09 +0000
Message-ID: <49104.rc230821754@nixpkgs.nixlore.dev>
In-Reply-To: <49104.rc230809853@nixpkgs.nixlore.dev>
References: <49104@nixpkgs.nixlore.dev> <49104.rc230809853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49104#discussion_r230821754
X-GitHub-Login: Mic92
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

I hope the function around bundler can be refactored a bit. I found them quite hard to follow.
