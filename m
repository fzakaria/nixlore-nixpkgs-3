From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Mon, 28 Dec 2026 06:57:48 +0000
Message-ID: <531657.rc5071180559@nixpkgs.nixlore.dev>
In-Reply-To: <531657.rc5021017358@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.rc5021017358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r5071180559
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

I'd say using symlinkJoin is perfectly valid here. mitm-cache needs a single directory tree for its cache, so we can't really do much here.

Regarding nix-update, we could probably implement this case upstream? Alternatively we could encourage a convention that exposes mitmCache attributes individually somehow, making building these FODs individually easier.
