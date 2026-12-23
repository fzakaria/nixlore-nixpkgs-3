From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebox: modify nuxt to enable reproducible builds
Date: Wed, 23 Dec 2026 18:25:12 +0000
Message-ID: <606089.rc5036844301@nixpkgs.nixlore.dev>
In-Reply-To: <606089.rc5022903083@nixpkgs.nixlore.dev>
References: <606089@nixpkgs.nixlore.dev> <606089.rc5022903083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606089#discussion_r5036844301
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -51,6 +51,15 @@ buildGoModule {
>    preBuild = ''
>      pushd ../frontend
>  
> +    # Nuxt embeds a random build ID and wall-clock timestamps in its manifest and prerendered pages.
> +    echo "buildId=$(basename "$src")" >> .nuxtrc
> +    nitro="$(realpath node_modules/nuxt)/../@nuxt/nitro-server/dist"

I don't know of any better way, so I think it's worth for reproducibility.
