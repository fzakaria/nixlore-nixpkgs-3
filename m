From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: add darwin support
Date: Mon, 23 Sep 2019 12:26:37 +0000
Message-ID: <68418.rc327084940@nixpkgs.nixlore.dev>
In-Reply-To: <68418.patch.d376787bef22@nixpkgs.nixlore.dev>
References: <68418@nixpkgs.nixlore.dev> <68418.patch.d376787bef22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68418#discussion_r327084940
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dante/default.nix b/pkgs/servers/dante/default.nix
> @@ -11,15 +11,15 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ pam libkrb5 cyrus_sasl miniupnpc ];
>  
> -  configureFlags = [
> -    "--with-libc=libc.so.6"
> -  ];
> +  configureFlags = ["--with-libc=libc${stdenv.targetPlatform.extensions.sharedLibrary}"];
> +
> +  dontAddDisableDepTrack = stdenv.lib.optional stdenv.isDarwin true;

Maybe just: 

```suggestion
  dontAddDisableDepTrack = stdenv.isDarwin;
```
