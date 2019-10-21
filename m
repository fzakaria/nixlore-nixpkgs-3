From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: switch to linux-x86 and linux-x86_64 targets
Date: Mon, 21 Oct 2019 04:22:16 +0000
Message-ID: <71457.rc336833398@nixpkgs.nixlore.dev>
In-Reply-To: <71457.rc336792092@nixpkgs.nixlore.dev>
References: <71457@nixpkgs.nixlore.dev> <71457.rc336792092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71457#discussion_r336833398
X-GitHub-Login: dingxiangfei2009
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

I am so damned. It should be `i686-linux`, sorry.
