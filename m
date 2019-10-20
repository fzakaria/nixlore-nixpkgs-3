From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: switch to linux-x86 and linux-x86_64 targets
Date: Sun, 20 Oct 2019 19:05:46 +0000
Message-ID: <71457.rc336792092@nixpkgs.nixlore.dev>
In-Reply-To: <71457.patch.ed88438ea513@nixpkgs.nixlore.dev>
References: <71457@nixpkgs.nixlore.dev> <71457.patch.ed88438ea513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71457#discussion_r336792092
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -44,10 +44,12 @@ let
>      # TODO(@Ericson2314): Improve with mass rebuild
>      configurePlatforms = [];
>      configureScript = {
> -        x86_64-darwin  = "./Configure darwin64-x86_64-cc";
> -        x86_64-solaris = "./Configure solaris64-x86_64-gcc";
>          armv6l-linux = "./Configure linux-armv4 -march=armv6";
>          armv7l-linux = "./Configure linux-armv4 -march=armv7-a";
> +        x86-linux = "./Configure linux-x86";

The `"x86-linux"`, is it a valid value for `stdenv.hostPlatform.system`?
