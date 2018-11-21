From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Wed, 21 Nov 2018 09:03:24 +0000
Message-ID: <50866.rc235301281@nixpkgs.nixlore.dev>
In-Reply-To: <50866.rc235239332@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.rc235239332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r235301281
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -105,6 +105,10 @@ let
>      '';
>  
>      postFixup = ''
> +      # fixes cross-compilation to pick the right perl,
> +      # since perl is also in nativeBuildInputs
> +      (sed -i -e '1 s!^.*$!${perl}/bin/perl!' $bin/bin/c_rehash)

`HASHBANGPERL` is only supported in openssl 1.1, but we still use openssl 1.0.2 in most places.
