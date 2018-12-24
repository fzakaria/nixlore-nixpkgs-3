From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: 3.0.5 -> 4.0.0
Date: Mon, 24 Dec 2018 16:01:21 +0000
Message-ID: <52770.rc243841919@nixpkgs.nixlore.dev>
In-Reply-To: <52770.rc243841353@nixpkgs.nixlore.dev>
References: <52770@nixpkgs.nixlore.dev> <52770.rc243841353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52770#discussion_r243841919
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
> @@ -47,7 +47,7 @@ let
>  
>        patchelf \
>          --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -        --set-rpath "${atomEnv.libPath}:${gtk2}/lib:${at-spi2-atk}/lib:$out/lib/electron" \
> +        --set-rpath "${atomEnv.libPath}:${stdenv.lib.makeLibraryPath [ gtk2 libuuid at-spi2-atk ]}:$out/lib/electron" \

Don't see it being listed in the dependencies anymore so I guess not.
