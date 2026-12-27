From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Sun, 27 Dec 2026 23:06:54 +0000
Message-ID: <531657.rc5068962117@nixpkgs.nixlore.dev>
In-Reply-To: <531657.rc5021017358@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.rc5021017358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r5068962117
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -501,6 +478,136 @@ Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 2
> [...]
> +  ];
> +
> +  mitmCache = fetchPnpmCache {
> +    # You may also pass patches, postPatch and more!
> +    inherit (finalAttrs) pname src;
> +    hash = "...";
> +  };
> +

@Scrumplex This will be the case in `modrinth-app-unwrapped`, which already uses `mitmCache = gradle.fetchDeps`. I worked around it with `symlinkJoin`, but seems a bit janky. (Didn't manage to build because https://hydra.nixos.org/build/358377394 is failing tho)

And `nix-update` does not really work with this either at the moment (the patch is somewhat simple tho). I'm not sure if it could support `symlinkJoin` easily.

I would rather have `pnpmCache` instead of `mitmCache`, but not sure how doable that is with the current mitm-cache infrastructure.
