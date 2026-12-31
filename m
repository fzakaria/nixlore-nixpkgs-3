From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: package cleanup
Date: Thu, 31 Dec 2026 09:23:40 +0000
Message-ID: <607192.rc5107821854@nixpkgs.nixlore.dev>
In-Reply-To: <607192.rc5107740770@nixpkgs.nixlore.dev>
References: <607192@nixpkgs.nixlore.dev> <607192.rc5107740770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607192#discussion_r5107821854
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
> @@ -355,9 +355,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -          lib.attrValues plugins
> -        )
> +        lib.filter (
> +          plugin:
> +          lib.isDerivation plugin
> +          && lib.meta.availableOn stdenv.hostPlatform plugin
> +          # skips plugins with unfree dependencies, e.g. distroav
> +          && (builtins.tryEval plugin.outPath).success

I can probably look at this another time, I didn't make these commits so I don't want to modify them too much
