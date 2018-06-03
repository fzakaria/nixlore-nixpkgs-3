From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-libev: supports darwin
Date: Sun, 03 Jun 2018 20:36:23 +0000
Message-ID: <41421.rc192601664@nixpkgs.nixlore.dev>
In-Reply-To: <41421.rc192601351@nixpkgs.nixlore.dev>
References: <41421@nixpkgs.nixlore.dev> <41421.rc192601351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41421#discussion_r192601664
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowsocks-libev/default.nix b/pkgs/tools/networking/shadowsocks-libev/default.nix
> @@ -24,6 +24,19 @@ stdenv.mkDerivation rec {
> [...]
>      mv $out/pkgconfig $out/lib
> +
> +    ${stdenv.lib.optionalString stdenv.isDarwin ''
> +      install_name_tool -change libcork.dylib $out/lib/libcork.dylib $out/lib/libipset.dylib
> +      install_name_tool -change libbloom.dylib $out/lib/libbloom.dylib $out/lib/libipset.dylib
> +
> +      for exe in $out/bin/*; do
> +        install_name_tool -change libmbedtls.dylib ${mbedtls}/lib/libmbedtls.dylib $exe

should I revert?
