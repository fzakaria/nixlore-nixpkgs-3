From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mass rebuild complicated cleanups
Date: Fri, 19 Oct 2018 20:01:19 +0000
Message-ID: <48721.rc226765957@nixpkgs.nixlore.dev>
In-Reply-To: <48721.patch.eae890db1201@nixpkgs.nixlore.dev>
References: <48721@nixpkgs.nixlore.dev> <48721.patch.eae890db1201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48721#discussion_r226765957
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/4.9/default.nix b/pkgs/development/compilers/gcc/4.9/default.nix
> @@ -424,7 +424,8 @@ stdenv.mkDerivation ({
>      platforms =
>        stdenv.lib.platforms.linux ++
>        stdenv.lib.platforms.freebsd ++
> -      stdenv.lib.platforms.illumos;
> +      stdenv.lib.platforms.illumos ++
> +      stdenv.lib.platforms.darwin;

IIRC gcc 4.8 is broken on darwin. Perhaps, the same is true for 4.9. Should probably use the ```meta.broken``` attribute to indicate that.
