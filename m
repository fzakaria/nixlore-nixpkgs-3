From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libass: enable libunibreak
Date: Fri, 11 Dec 2026 19:12:38 +0000
Message-ID: <600841.rc4892629279@nixpkgs.nixlore.dev>
In-Reply-To: <600841.patch.b07ca81af279@nixpkgs.nixlore.dev>
References: <600841@nixpkgs.nixlore.dev> <600841.patch.b07ca81af279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600841#discussion_r4892629279
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211191238.zXyDVpJtTVC4CMiXzyTP52sogTNxUBTSDY9MVDAESFs@z>

> diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    configureFlags = [
> +    "--enable-libunibreak" # Ensure proper Unicode/CJK line-breaking support

Please use `lib.enableFeature` just like the ones below.
