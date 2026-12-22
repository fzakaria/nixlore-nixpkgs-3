From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebox: modify nuxt to enable reproducible builds
Date: Tue, 22 Dec 2026 19:39:53 +0000
Message-ID: <606089.rc5022903083@nixpkgs.nixlore.dev>
In-Reply-To: <606089.patch.63706e159898@nixpkgs.nixlore.dev>
References: <606089@nixpkgs.nixlore.dev> <606089.patch.63706e159898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606089#discussion_r5022903083
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222193953.-UixDH7uXINGpzE8xORjuFUixx_EFIvkF6nESosz0DA@z>

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -51,6 +51,15 @@ buildGoModule {
>    preBuild = ''
>      pushd ../frontend
>  
> +    # Nuxt embeds a random build ID and wall-clock timestamps in its manifest and prerendered pages.
> +    echo "buildId=$(basename "$src")" >> .nuxtrc
> +    nitro="$(realpath node_modules/nuxt)/../@nuxt/nitro-server/dist"

I don't really like reaching so far into a package to do this, so if it's not worth it or there's a better way please lmk.
