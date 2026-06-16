From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 18:01:34 +0000
Message-ID: <531657.rc3422932208@nixpkgs.nixlore.dev>
In-Reply-To: <531657.r4508981749@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.r4508981749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3422932208
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616180134.2My43uqGJnvf0a5jASZH3olssPu_G3QItcjCWE6KfXo@z>

> diff --git a/pkgs/by-name/pn/pnpm-fetch-cache/src/registry.ts b/pkgs/by-name/pn/pnpm-fetch-cache/src/registry.ts
> @@ -0,0 +1,38 @@
> +import { getLogger } from '@logtape/logtape'
> +import { removeSuffix } from '@pnpm/deps.path'
> +
> +const logger = getLogger(['pnpm-fetch-cache', 'index'])
> +
> +export const defaultRegistry = 'https://registry.npmjs.org' as const
> +
> +const namePattern = /^(@?[^@/]+(?:\/([^@/]+))?)@(.+)$/

Good to give an example of what this regex is extracting data from. Cause it's just a blob of characters here, not sure what it's supposed to do.
