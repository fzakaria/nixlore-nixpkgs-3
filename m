From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Sat, 30 Nov 2019 15:11:19 +0000
Message-ID: <72418.rc352289571@nixpkgs.nixlore.dev>
In-Reply-To: <72418.patch.ad9b68ca0403@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev> <72418.patch.ad9b68ca0403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#discussion_r352289571
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -14,6 +18,16 @@ stdenv.mkDerivation rec{
>      sha256 = "5c7d93f15579e37aa2d1dc79e8f5ac675f59045fceddf604ae0f1550eb03bf96";
>    };
>  
> +  desktop = optional withGui (fetchurl {
> +    url = "https://raw.githubusercontent.com/bitcoin-core/packaging/${majorVersion}/debian/bitcoin-qt.desktop";

I'd prefer you use [`majorMinor`](https://github.com/NixOS/nixpkgs/blob/909904d0ae8750cd6df237b7b439fd2ffeba6273/lib/versions.nix#L45) instead of defining your own `majorVersion`.
