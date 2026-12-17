From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix cross compiling
Date: Thu, 17 Dec 2026 20:22:44 +0000
Message-ID: <603495.rc4968595050@nixpkgs.nixlore.dev>
In-Reply-To: <603495.rc4967210283@nixpkgs.nixlore.dev>
References: <603495@nixpkgs.nixlore.dev> <603495.rc4967210283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603495#discussion_r4968595050
X-GitHub-Login: DaGenix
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

I think we need both. Since, atuin stores data to sqlite and supports connecting to stuff over the network, i assume that it required openssl and sqlite to both be in `buildInputs`. The build process itself also needs to link to openssl and sqlite - I think, but am not 100% sure, that this requirement comes from sqlx-macros where it builds a proc macro - and that proc macro has to be able to run on the machine that is doing the building. so, we need sqlite and openssl here as well in `depsBuildBuild` to get versions of those libraries that can be used from the build machine itself.
