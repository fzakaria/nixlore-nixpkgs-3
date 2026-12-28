From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Mon, 28 Dec 2026 12:21:50 +0000
Message-ID: <531657.rc5073812281@nixpkgs.nixlore.dev>
In-Reply-To: <531657.rc5021017358@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.rc5021017358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r5073812281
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

> whereas symlinkJoin would obscure them slightly.

I just checked, `symlinkJoin` converts them to strings, so I think it's not possible to get the original derivation:
```
nix-repl> modrinth-app-unwrapped.mitmCache.paths
[
  "/nix/store/jksxk573i1kz1mjbb2bc15y50cnhxppa-modrinth-app-unwrapped-deps"
  "/nix/store/4qpajicci3zrv5113q8m2023cp8rpydy-modrinth-app-unwrapped-pnpm-cache"
]
```

I like the `mitmCaches` approach! Hopefully that is merged soon so we can use it.
