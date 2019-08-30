From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] parity: 2.5.6 -> 2.5.7, parity-beta: 2.6.1 -> 2.6.2
Date: Fri, 30 Aug 2019 15:58:02 +0000
Message-ID: <67755.rc319576717@nixpkgs.nixlore.dev>
In-Reply-To: <67755.patch.b2cc915003eb@nixpkgs.nixlore.dev>
References: <67755@nixpkgs.nixlore.dev> <67755.patch.b2cc915003eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67755#discussion_r319576717
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/parity/parity.nix b/pkgs/applications/blockchains/parity/parity.nix
> @@ -26,10 +26,7 @@ rustPlatform.buildRustPackage rec {
>      inherit sha256;
>    };
>  
> -  buildInputs = [
> -    pkgconfig cmake perl
> -    systemd.lib systemd.dev openssl openssl.dev
> -  ];
> +  buildInputs = [ cmake openssl perl pkgconfig systemd ];

Are we sure we need `cmake` and `pkgconfig` as `buildInputs`? Those are typically only needed during the build so they're `nativeBuildInputs`.
