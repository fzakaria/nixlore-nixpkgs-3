From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: add darwin support
Date: Thu, 07 Nov 2019 12:31:54 +0000
Message-ID: <68418.rc343625853@nixpkgs.nixlore.dev>
In-Reply-To: <68418.rc326790070@nixpkgs.nixlore.dev>
References: <68418@nixpkgs.nixlore.dev> <68418.rc326790070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68418#discussion_r343625853
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dante/default.nix b/pkgs/servers/dante/default.nix
> @@ -11,15 +11,16 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ pam libkrb5 cyrus_sasl miniupnpc ];
>  
> -  configureFlags = [
> -    "--with-libc=libc.so.6"
> -  ];
> +  configureFlags = if stdenv.isDarwin then ["--with-libc=libc.dylib"]

@LnL7 This change broke Dante under Linux. Dante doesn't work with the ld script `libc.so`, it needs the actual shared object (or a symlink to it) because it `dlopen()`s it at runtime. The method Dante's makefile uses to automatically locate the actual SO does not work within Nix's build environment, which is why I had the expression pointed to the correct file to begin with.
