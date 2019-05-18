From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanji-stroke-order-font: init at 4.002
Date: Sat, 18 May 2019 08:29:55 +0000
Message-ID: <61659.rc285334107@nixpkgs.nixlore.dev>
In-Reply-To: <61659.patch.52dca1c459b2@nixpkgs.nixlore.dev>
References: <61659@nixpkgs.nixlore.dev> <61659.patch.52dca1c459b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61659#discussion_r285334107
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kanji-stroke-order-font/default.nix b/pkgs/data/fonts/kanji-stroke-order-font/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchzip }:
> +
> +let
> +  version = "v4.002";
> +in fetchzip {
> +  name = "kanji-stroke-order-font-${version}";
> +
> +  url = "https://sites.google.com/site/nihilistorguk/KanjiStrokeOrders_${version}.zip?attredirects=0";

Please remove the `v` from `version`, so that it follows the [styleguide](https://nixos.org/nixpkgs/manual/#sec-package-naming)

```suggestion
  url = "https://sites.google.com/site/nihilistorguk/KanjiStrokeOrders_v${version}.zip?attredirects=0";
```
