From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Sun, 17 Nov 2019 16:42:21 +0000
Message-ID: <72418.rc347146378@nixpkgs.nixlore.dev>
In-Reply-To: <72418.patch.ad9b68ca0403@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev> <72418.patch.ad9b68ca0403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#discussion_r347146378
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -14,6 +18,16 @@ stdenv.mkDerivation rec{
> [...]
>  
> +  desktop = optional withGui (fetchurl {
> +    url = "https://raw.githubusercontent.com/bitcoin-core/packaging/${majorVersion}/debian/bitcoin-qt.desktop";
> +    sha256 = "0cpna0nxcd1dw3nnzli36nf9zj28d2g9jf5y0zl9j18lvanvniha";
> +  });
> +
> +  pixmap = optional withGui (fetchurl {
> +    url = "https://raw.githubusercontent.com/bitcoin/bitcoin/v${version}/src/qt/res/src/bitcoin.svg";

It would be better to use

```
url = "https://raw.githubusercontent.com/bitcoin/bitcoin/v${version}/share/pixmaps/bitcoin128.png";
```

So we don't install an SVG file with the PNG extension.
