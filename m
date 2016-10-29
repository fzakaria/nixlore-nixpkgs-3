From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sat, 29 Oct 2016 17:12:57 +0000
Message-ID: <19973.rc85644346@nixpkgs.nixlore.dev>
In-Reply-To: <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev> <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#discussion_r85644346
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v4.nix b/pkgs/development/web/nodejs/v4.nix
> @@ -1,6 +1,8 @@
>  { stdenv, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
>  , pkgconfig, runCommand, which, libtool
>  , callPackage
> +, withoutNpm ? true

Wouldn't you want to default to `false` to not alter the "normal" packages?
