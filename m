From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Android Cross compilation
Date: Mon, 26 Feb 2018 17:05:43 +0000
Message-ID: <35451.rc170664249@nixpkgs.nixlore.dev>
In-Reply-To: <35451.rc170658699@nixpkgs.nixlore.dev>
References: <35451@nixpkgs.nixlore.dev> <35451.rc170658699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35451#discussion_r170664249
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
> @@ -1,5 +1,6 @@
>  { fetchurl, stdenv, lib
>  , buildPlatform, hostPlatform
> +, androidMinimal ? stdenv.hostPlatform.useAndroidPrebuilt

Yeah these two hacky (in that they do a bunch of mutually-unrelated random things) `androidMinimal` options were cargo-cults on my part. I've just been lacking the time to go back and empirically derive what's actually needed. Kinda want a "mea culpa style" name for that reason to acknowledge the tech debt, but I'm open to suggestions.
