From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix cross compiling
Date: Thu, 17 Dec 2026 22:21:41 +0000
Message-ID: <603495.rc4970050059@nixpkgs.nixlore.dev>
In-Reply-To: <603495.rc4967210283@nixpkgs.nixlore.dev>
References: <603495@nixpkgs.nixlore.dev> <603495.rc4967210283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603495#discussion_r4970050059
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -43,6 +43,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pkg-config
>    ];
>  
> +  depsBuildBuild = [
> +    pkg-config
> +    openssl

I concur that these are covering two different sets of dependencies. atuin definitely needs the buildInputs.
