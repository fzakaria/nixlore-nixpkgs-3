From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 18:20:50 +0000
Message-ID: <531657.rc3423045927@nixpkgs.nixlore.dev>
In-Reply-To: <531657.r4508981749@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.r4508981749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3423045927
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616182050.K0bs9tj-UkknO_vMdsSN9boX3aS83ENngj-9l7Z44H0@z>

> diff --git a/pkgs/by-name/pn/pnpm-fetch-cache/src/registry.ts b/pkgs/by-name/pn/pnpm-fetch-cache/src/registry.ts
> @@ -0,0 +1,38 @@
> [...]
> +
> +const logger = getLogger(['pnpm-fetch-cache', 'index'])
> +
> +export const defaultRegistry = 'https://registry.npmjs.org' as const
> +
> +const namePattern = /^(@?[^@/]+(?:\/([^@/]+))?)@(.+)$/
> +
> +export const registryUrlForPackage = (

How does this interact with workspace and file dependencies?
