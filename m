From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argp-standalone: add x86_64-linux support
Date: Thu, 20 Dec 2018 20:18:03 +0000
Message-ID: <52589.rc243404838@nixpkgs.nixlore.dev>
In-Reply-To: <52589.patch.2fe4ab320096@nixpkgs.nixlore.dev>
References: <52589@nixpkgs.nixlore.dev> <52589.patch.2fe4ab320096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52589#discussion_r243404838
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/argp-standalone/default.nix b/pkgs/development/libraries/argp-standalone/default.nix
> @@ -34,8 +48,8 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      homepage = "https://www.lysator.liu.se/~nisse/misc/";
>      description = "Standalone version of arguments parsing functions from GLIBC";
> -    platforms = platforms.darwin;
> +    platforms = with platforms; darwin ++ [ "x86_64-linux" ];
>      maintainers = with maintainers; [ amar1729 ];
> -    license = stdenv.lib.licenses.gpl2;
> +    license = with licenses; gpl2;

```suggestion
    license = licenses.gpl2;
```
