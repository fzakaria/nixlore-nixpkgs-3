From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Wed, 21 Nov 2018 17:53:43 +0000
Message-ID: <50866.rc235487542@nixpkgs.nixlore.dev>
In-Reply-To: <50866.rc235239332@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.rc235239332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r235487542
X-GitHub-Login: LnL7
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

Yeah, the stdenv was broken. Since this is the second time I think that change has a bit too much impact to merge into staging directly, we should run it through a separate jobset first to get an overview of the breakages.
