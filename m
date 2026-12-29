From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Tue, 29 Dec 2026 23:07:12 +0000
Message-ID: <597062.rc5092169264@nixpkgs.nixlore.dev>
In-Reply-To: <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5092169264
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229230712.w1a6OUe4Gh_GEe2fBqw2x28872la-ujPMu-az9EEJok@z>

> diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
> @@ -71,11 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # docbuilding.
> -    (fetchpatch2 {
> -      url = "https://github.com/sagemath/sage/commit/854ea0e546ee24ff09072ee77550b944b54f697c.patch?full_index=1";
> -      revert = true;
> -      hash = "sha256-j5evAmOtKEG4OVFb/w/SVY2vvP5BSkqHBDmnroh8XY0=";
> -    })
> +    ./patches/remove-pyi-references.patch
> +

```suggestion
```
I'm unfamiliar with the original reason for having this patch, but the docs built fine for me without it, I think.
