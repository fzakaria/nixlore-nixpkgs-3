From: "vessd" <vessd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimi-code: init at 2.4.0
Date: Mon, 16 Nov 2026 10:16:59 +0000
Message-ID: <556629.rc4584459874@nixpkgs.nixlore.dev>
In-Reply-To: <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
References: <556629@nixpkgs.nixlore.dev> <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556629#discussion_r4584459874
X-GitHub-Login: vessd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116101659.2hP0JGDHwrEyc-1ORTL1EkWvZEQhAIp9KL5hF1C3tPI@z>

> diff --git a/pkgs/by-name/ki/kimi-code/package.nix b/pkgs/by-name/ki/kimi-code/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    hash = "sha256-y/uS6e7OdqH3UUqxZXbexxewI1JqbT20P5czcHL6J5Q=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pnpm run build:packages
> +    pnpm --filter @moonshot-ai/kimi-code run build

```suggestion
    pnpm --filter @moonshot-ai/kimi-code build
```
The output (dist/main.mjs, dist-web, node_modules) is byte-identical with or without it (checked sha256). Looks like a waste of build time, but I could be wrong.
