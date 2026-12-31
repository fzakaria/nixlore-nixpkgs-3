From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: package cleanup
Date: Thu, 31 Dec 2026 09:12:10 +0000
Message-ID: <607192.rc5107740770@nixpkgs.nixlore.dev>
In-Reply-To: <607192.patch.8cefa6afe9f2@nixpkgs.nixlore.dev>
References: <607192@nixpkgs.nixlore.dev> <607192.patch.8cefa6afe9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607192#discussion_r5107740770
X-GitHub-Login: iedame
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

optional nit: `tryEval` here also skips plugins that fail for other reasons, such as being marked broken. But I believe that's not a problem for the plugin set, just good to known and maybe worth including in the comment.
