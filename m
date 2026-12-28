From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Mon, 28 Dec 2026 11:52:25 +0000
Message-ID: <531657.rc5073571049@nixpkgs.nixlore.dev>
In-Reply-To: <531657.rc5021017358@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.rc5021017358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r5073571049
X-GitHub-Login: Scrumplex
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

I proposed https://github.com/chayleaf/mitm-cache/pull/9 upstream.

What about the following format:

We extend the mitm-cache configure hook by either taking `mitmCache` or `mitmCaches` (similar to src vs srcs).

if both are defined we could error out to make our lives easier.

A derivation could then look like this:

```nix
stdenv.mkDerivation {
  // ...

  nativeBuildInputs = [
    gradle
    pnpm_12
    nodejs
    pnpmCacheConfigHook
  ];

  mitmCaches = [
    (gradle.fetchDeps { /* ... */ })
    (fetchPnpmCache { /* ... */ })
  ];
  
  // ...
}
```

mitm-cache's config hook will just add all entries of `mitmCaches` to the `mitm-cache replay` call in the order they were defined. I think this would be the most elegant solution, as this will make the individual FODs accessible using the derivation's attributes, whereas symlinkJoin would obscure them slightly.
