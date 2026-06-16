From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 14:13:08 +0000
Message-ID: <531657.rc3421429403@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421429403
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616141308.YQNVUum8Z8qH7lGWxp45El9-B3gvdfCcZLTyJQQgAhA@z>

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -520,6 +525,96 @@ Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 2
> [...]
> +
> +Here is an example:
> +
> +```nix
> +{
> +  fetchPnpmCache,
> +  nodejs,
> +  pnpm, # Optionally, use a pinned version if needed

I would highly recommend pinning pnpm for all packages, and would not encourage users to unpin it. Hashes are likely to change between major versions, and there are many breaking changes in config and such between pnpm versions.
