From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-geiger: fix darwin build
Date: Wed, 06 Nov 2019 22:19:56 +0000
Message-ID: <72927.rc343358766@nixpkgs.nixlore.dev>
In-Reply-To: <72927.patch.524b55bbd159@nixpkgs.nixlore.dev>
References: <72927@nixpkgs.nixlore.dev> <72927.patch.524b55bbd159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72927#discussion_r343358766
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-geiger/default.nix b/pkgs/development/tools/rust/cargo-geiger/default.nix
> @@ -1,6 +1,8 @@
>  { stdenv, lib, fetchFromGitHub
>  , rustPlatform, pkgconfig
> -, openssl, Security }:
> +, openssl
> +# darwin

Can we remove this if it’s unused?
