From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] misc cross fixes, batch 4
Date: Tue, 23 Jan 2018 23:27:37 +0000
Message-ID: <34198.rc163409973@nixpkgs.nixlore.dev>
In-Reply-To: <34198.patch.c68aa532d68d@nixpkgs.nixlore.dev>
References: <34198@nixpkgs.nixlore.dev> <34198.patch.c68aa532d68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34198#discussion_r163409973
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -75,8 +75,13 @@ stdenv.mkDerivation rec {
>    # internal pcre would only add <200kB, but it's relatively common
>    configureFlags = [ "--with-pcre=system" ]
>      ++ optional stdenv.isDarwin "--disable-compile-warnings"
> -    ++ optional (stdenv.isFreeBSD || stdenv.isSunOS) "--with-libiconv=gnu"
> -    ++ optional stdenv.isSunOS "--disable-dtrace";
> +    ++ optional (stdenv.isFreeBSD || stdenv.isSunOS || (stdenv.hostPlatform.libc != "glibc")) "--with-libiconv=gnu"

I think `stdenv.hostPlatform.libc != "glibc"` covers the rest
