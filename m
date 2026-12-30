From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kochi-substitute: use installFonts, finalAttrs
Date: Wed, 30 Dec 2026 00:13:19 +0000
Message-ID: <609185.rc5092685278@nixpkgs.nixlore.dev>
In-Reply-To: <609185.patch.4e334c62a784@nixpkgs.nixlore.dev>
References: <609185@nixpkgs.nixlore.dev> <609185.patch.4e334c62a784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609185#discussion_r5092685278
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kochi-substitute/package.nix b/pkgs/by-name/ko/kochi-substitute/package.nix
> @@ -1,40 +1,38 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
>  
>    src = fetchurl {
> -    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-gothic_${version}-15_all.deb";
> +    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-gothic_${finalAttrs.version}-15_all.deb";
>      sha256 = "6e2311cd8e880a9328e4d3eef34a1c1f024fc87fba0dce177a0e1584a7360fea";

nit: hash while we're at it?
