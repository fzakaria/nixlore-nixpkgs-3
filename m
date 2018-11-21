From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Wed, 21 Nov 2018 18:02:54 +0000
Message-ID: <50866.rc235490195@nixpkgs.nixlore.dev>
In-Reply-To: <50866.rc235239332@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.rc235239332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r235490195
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

I probably don't need this change to make cross-compiling rust packages work. So I will split it of probably later.
