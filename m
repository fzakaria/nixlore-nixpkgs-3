From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger: build correctly on darwin
Date: Tue, 06 Feb 2018 04:10:20 +0000
Message-ID: <34646.rc166183279@nixpkgs.nixlore.dev>
In-Reply-To: <34646.patch.cc2c594a9bfb@nixpkgs.nixlore.dev>
References: <34646@nixpkgs.nixlore.dev> <34646.patch.cc2c594a9bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34646#discussion_r166183279
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -965,37 +969,43 @@ self: super: {
> [...]
>            mkdir -p $out/share/man/man$i
>            cp $j $out/share/man/man$i/
>          done
>        done
> -      mkdir $out/share/info
> -      cp $data/share/${self.ghc.name}/${pkgs.stdenv.system}-${self.ghc.name}/*/*.info $out/share/info/
> +      for i in $data/share/${self.ghc.name}/${ghc_system}-${self.ghc.name}/*/*.info; do
> +        mkdir -p $out/share/info

Why didn't you just replace the old `mkdir $out/share/info` with `mkdir -p $out/share/info`?
The behaviour should be the same as this loop.
