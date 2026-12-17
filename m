From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sccache: fix static build
Date: Thu, 17 Dec 2026 13:50:50 +0000
Message-ID: <603649.rc4963168966@nixpkgs.nixlore.dev>
In-Reply-To: <603649.patch.b2052fed5ba2@nixpkgs.nixlore.dev>
References: <603649@nixpkgs.nixlore.dev> <603649.patch.b2052fed5ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603649#discussion_r4963168966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
> @@ -71,6 +72,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      cacert
>    ];
>  
> +  checkFlags = [
> +    "--exact"

This too. Also, why do you need both `checkFlags` and `cargoTestFlags`.
