From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raxml: Add Darwin and introduce AVX and AVX2 builds
Date: Thu, 31 Dec 2026 21:44:24 +0000
Message-ID: <504364.rc5112976155@nixpkgs.nixlore.dev>
In-Reply-To: <504364.rc5080490755@nixpkgs.nixlore.dev>
References: <504364@nixpkgs.nixlore.dev> <504364.rc5080490755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504364#discussion_r5112976155
X-GitHub-Login: unode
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

Thabks for the quick feedback. Then I think it will be wiser to drop Darwin in this PR and only provide the other optimised targets. Otherwise this will generate unnecessary work / noise.

I will push the changes as soon as I manage.
