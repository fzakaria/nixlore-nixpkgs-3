From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 05:06:25 +0000
Message-ID: <34645.rc166188460@nixpkgs.nixlore.dev>
In-Reply-To: <34645.r94226720@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.r94226720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166188460
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -26,7 +26,9 @@ rec {
>        libc =
>          /**/ if final.isDarwin then "libSystem"
>          else if final.isMinGW  then "msvcrt"
> -        else if final.isLinux  then "glibc"
> +        else if final.isLinux && final.isGlibc then "glibc"

I'm not wild about how `libc` and the new `is*` predicates are somewhat disconnected. But I see its the best choice given how things are today. Maybe the solution is to move `libc` into `parsed`?
