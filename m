From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: clean-ups & build docs
Date: Wed, 20 May 2020 16:17:49 +0000
Message-ID: <87904.rc428139913@nixpkgs.nixlore.dev>
In-Reply-To: <87904.rc426461405@nixpkgs.nixlore.dev>
References: <87904@nixpkgs.nixlore.dev> <87904.rc426461405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87904#discussion_r428139913
X-GitHub-Login: jtojnar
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

Build scripts need build python and some gobject utils are written in python so they need host python.
