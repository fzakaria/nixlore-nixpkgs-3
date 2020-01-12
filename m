From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: fix package under Linux
Date: Sun, 12 Jan 2020 16:46:12 +0000
Message-ID: <73746.rc365595776@nixpkgs.nixlore.dev>
In-Reply-To: <73746.patch.a2169c31feb3@nixpkgs.nixlore.dev>
References: <73746@nixpkgs.nixlore.dev> <73746.patch.a2169c31feb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73746#discussion_r365595776
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dante/default.nix b/pkgs/servers/dante/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ pam libkrb5 cyrus_sasl miniupnpc ];
>  
> -  configureFlags = ["--with-libc=libc${stdenv.targetPlatform.extensions.sharedLibrary}"];
> +  configureFlags = if !stdenv.isDarwin

On linux no config flag is required to build it properly:
```suggestion
  configureFlags = with stdenv; lib.optional isDarwin "--with-libc=libc${stdenv.targetPlatform.extensions.sharedLibrary}";
```
