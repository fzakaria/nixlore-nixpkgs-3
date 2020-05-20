From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: clean-ups & build docs
Date: Wed, 20 May 2020 15:03:58 +0000
Message-ID: <87904.rc428086472@nixpkgs.nixlore.dev>
In-Reply-To: <87904.rc426461405@nixpkgs.nixlore.dev>
References: <87904@nixpkgs.nixlore.dev> <87904.rc426461405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87904#discussion_r428086472
X-GitHub-Login: FRidh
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

maybe they link against the interpreter, that is, use the C API?
