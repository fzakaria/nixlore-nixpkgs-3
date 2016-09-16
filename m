From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-6_x: 6.4.0 -> 6.6.0
Date: Fri, 16 Sep 2016 19:17:16 +0000
Message-ID: <18672.rc79234072@nixpkgs.nixlore.dev>
In-Reply-To: <18672.rc79231216@nixpkgs.nixlore.dev>
References: <18672@nixpkgs.nixlore.dev> <18672.rc79231216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18672#discussion_r79234072
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v6.nix b/pkgs/development/web/nodejs/v6.nix
> @@ -8,8 +8,8 @@ let
> [...]
>  in import ./nodejs.nix (args // rec {
> -  version = "6.4.0";
> -  sha256 = "1b3xpp38fd2y8zdkpvkyyvsddh5y4vly81hxkf9hi6wap0nqidj9";
> +  version = "6.6.0";
> +  sha256 = "0cqswab9idbz5kzj50fnalg1zrircmbn9qga0cr33lvjnv98a134";
>    extraBuildInputs = stdenv.lib.optionals stdenv.isDarwin
>      [ CoreServices ApplicationServices ];
>    preBuild = stdenv.lib.optionalString stdenv.isDarwin ''

I just tried compiling without. Failed
```
In file included from ../src/node_mutex.h:4:
../src/util.h:20:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>  // NOLINT(build/c++tr1)
         ^
1 error generated.
```
