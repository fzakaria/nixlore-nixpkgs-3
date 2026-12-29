From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raxml: Add Darwin and introduce AVX and AVX2 builds
Date: Tue, 29 Dec 2026 00:45:02 +0000
Message-ID: <504364.rc5080490755@nixpkgs.nixlore.dev>
In-Reply-To: <504364.patch.445ba6c6c02c@nixpkgs.nixlore.dev>
References: <504364@nixpkgs.nixlore.dev> <504364.patch.445ba6c6c02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504364#discussion_r5080490755
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raxml/package.nix b/pkgs/by-name/ra/raxml/package.nix
> @@ -19,38 +23,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    maintainers = [ lib.maintainers.unode ];
> +    maintainers = with lib.maintainers; [
> +      unode
> +    ];
>      platforms = [
> -      "i686-linux"
>        "x86_64-linux"
> +      "x86_64-darwin"

```suggestion
```

Use `lib.platforms.darwin`.
