From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: clean-ups & build docs
Date: Mon, 18 May 2020 08:41:20 +0000
Message-ID: <87904.rc426461405@nixpkgs.nixlore.dev>
In-Reply-To: <87904.patch.c9857dee7db3@nixpkgs.nixlore.dev>
References: <87904@nixpkgs.nixlore.dev> <87904.patch.c9857dee7db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87904#discussion_r426461405
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -59,19 +59,22 @@ stdenv.mkDerivation rec {
> [...]
> +    python3
> +    setupHook # move .gir files
>    ];
>  
>    buildInputs = [
> -    flex
> -    bison
>      python3

cc @FRidh from a cross-compiling perspective we usually used the build-native python interpreter to build python packages, no?
