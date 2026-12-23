From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebox: modify nuxt to enable reproducible builds
Date: Wed, 23 Dec 2026 18:40:11 +0000
Message-ID: <606089.rc5037015265@nixpkgs.nixlore.dev>
In-Reply-To: <606089.rc5036834239@nixpkgs.nixlore.dev>
References: <606089@nixpkgs.nixlore.dev> <606089.rc5036834239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606089#discussion_r5037015265
X-GitHub-Login: tebriel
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

`src.outputHash` has `/` in it and this leads to errors building.

Example error where `src.outputHash` was `'sha256-dsZurmNjtJ8Dzpu/SPipI2/0ucZe/eQ5/sOdUovW6fo=`.

Let me know if I misunderstood the suggestion!

```
>  ERROR  ENOENT: no such file or directory, open '/build/source/frontend/.nuxt/manifest/meta/'sha256-dsZurmNjtJ8Dzpu/SPipI2/0ucZe/eQ5/sOdUovW6fo='.json'
```
