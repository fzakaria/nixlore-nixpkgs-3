From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 18:03:24 +0000
Message-ID: <531657.rc3422942221@nixpkgs.nixlore.dev>
In-Reply-To: <531657.r4508981749@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.r4508981749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3422942221
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616180324.xADeTGrGSaR_E21-VD5KzvyG37NzCKwGwAhl12Yfxa0@z>

> diff --git a/pkgs/by-name/pn/pnpm-fetch-cache/src/registry.ts b/pkgs/by-name/pn/pnpm-fetch-cache/src/registry.ts
> @@ -0,0 +1,38 @@
> [...]
> +	specifier: string,
> +	registry: string = defaultRegistry,
> +) => {
> +	const packageId = removeSuffix(specifier)
> +
> +	const matches = packageId.match(namePattern)
> +	if (!matches || matches.length < 4) {
> +		throw new Error(`Package ${packageId} did not match pattern`)

If this does occur, what is it supposed to match? What pattern? Is there anything the user can do?
