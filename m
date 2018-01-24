From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] misc cross fixes, batch 4
Date: Wed, 24 Jan 2018 00:45:35 +0000
Message-ID: <34198.rc163425920@nixpkgs.nixlore.dev>
In-Reply-To: <34198.rc163409973@nixpkgs.nixlore.dev>
References: <34198@nixpkgs.nixlore.dev> <34198.rc163409973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34198#discussion_r163425920
X-GitHub-Login: dtzWill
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

I thought so but didn't want to get that wrong... :).
