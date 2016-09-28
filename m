From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Wed, 28 Sep 2016 08:26:24 +0000
Message-ID: <17670.rc80865094@nixpkgs.nixlore.dev>
In-Reply-To: <17670.patch.ad2008237341@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev> <17670.patch.ad2008237341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#discussion_r80865094
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/parity.nix b/pkgs/applications/altcoins/parity.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +with rustPlatform;
> +
> +buildRustPackage rec {
> +  name = "parity-${version}";
> +  version = "1.3.0";
> +
> +  src = fetchurl {

Better use `fetchFromGitHub`
