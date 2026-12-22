From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 22 Dec 2026 17:14:04 +0000
Message-ID: <531657.rc5021017358@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r5021017358
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222171404.BU2vXkJHVB9W4UqIKHa9M00USBPHuCCQjkMmF0V39As@z>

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

The only worry I have is that in the future another fetcher might want to use `mitmCache` too. But it seems easily mergeable at least? It's just a standard file tree structure, so we could just merge the two derivations if/when that's the case.
