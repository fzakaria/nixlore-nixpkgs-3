From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix cross compiling
Date: Thu, 17 Dec 2026 18:35:34 +0000
Message-ID: <603495.rc4967210283@nixpkgs.nixlore.dev>
In-Reply-To: <603495.patch.ebf5db3ae275@nixpkgs.nixlore.dev>
References: <603495@nixpkgs.nixlore.dev> <603495.patch.ebf5db3ae275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603495#discussion_r4967210283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217183534.-DRWD6H7iV5KRCbsA9cpNBDWl6FP_K2qic_FMVL8xMg@z>

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -43,6 +43,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pkg-config
>    ];
>  
> +  depsBuildBuild = [
> +    pkg-config
> +    openssl

Do we need those packages at two places now or only here?
