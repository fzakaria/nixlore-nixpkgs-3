From: "arnarg" <arnarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: add darwin support
Date: Tue, 17 Sep 2019 21:52:21 +0000
Message-ID: <68418.rc325402140@nixpkgs.nixlore.dev>
In-Reply-To: <68418.rc322759944@nixpkgs.nixlore.dev>
References: <68418@nixpkgs.nixlore.dev> <68418.rc322759944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68418#discussion_r325402140
X-GitHub-Login: arnarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dante/default.nix b/pkgs/servers/dante/default.nix
> @@ -11,15 +11,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  configureFlags = [
> -    "--with-libc=libc.so.6"
> -  ];
> +  configureFlags = if stdenv.isDarwin then ["--with-libc=libc.dylib"]
> +                                      else ["--with-libc=libc.so.6"];
> +
> +  dontAddDisableDepTrack = stdenv.lib.optional stdenv.isDarwin true;

But do we want that on platforms that don't need it?
