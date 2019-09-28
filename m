From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: add darwin support
Date: Sat, 28 Sep 2019 04:07:59 +0000
Message-ID: <68418.rc329295885@nixpkgs.nixlore.dev>
In-Reply-To: <68418.rc322759944@nixpkgs.nixlore.dev>
References: <68418@nixpkgs.nixlore.dev> <68418.rc322759944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68418#discussion_r329295885
X-GitHub-Login: Shados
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

It's not needed on non-Darwin platforms, so unconditionally setting it to `true` would be undesirable. Using a list here (via `lib.optional`) is harmless, but unnecessary: `dontAddDisableDepTrack = stdenv.isDarwin;` should be fine. I still think something strange is going on with that, but I don't have any realistic way of looking into it, as I don't have access to any Darwin systems.
