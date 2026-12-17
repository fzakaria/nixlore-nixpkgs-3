From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 1.0.0 -> 1.0.2
Date: Thu, 17 Dec 2026 11:37:04 +0000
Message-ID: <598387.rc4961509787@nixpkgs.nixlore.dev>
In-Reply-To: <598387.rc4961446575@nixpkgs.nixlore.dev>
References: <598387@nixpkgs.nixlore.dev> <598387.rc4961446575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598387#discussion_r4961509787
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
> @@ -59,7 +59,7 @@ buildGoModule (finalAttrs: {
>  
>    passthru = {
>      updateScript = ./update.sh;
> -    schema_version = 34;
> +    schema_version = 35;

This is not a "raise when security update happens", this exists because in the past adguardhome added settings that instantly blocked many domains and renamed a few settings breaking everyone's setups, it should match the upstream value.
