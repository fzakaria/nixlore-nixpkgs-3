From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: add darwin support
Date: Fri, 08 Nov 2019 08:14:27 +0000
Message-ID: <68418.rc344028793@nixpkgs.nixlore.dev>
In-Reply-To: <68418.rc326790070@nixpkgs.nixlore.dev>
References: <68418@nixpkgs.nixlore.dev> <68418.rc326790070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68418#discussion_r344028793
X-GitHub-Login: LnL7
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

I think I misunderstood what this was for then, sounds like it's probably not necessary on darwin at all in that case.
