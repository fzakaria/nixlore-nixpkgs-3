From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 14:40:56 +0000
Message-ID: <531657.rc3421642043@nixpkgs.nixlore.dev>
In-Reply-To: <531657.rc3421355328@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.rc3421355328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421642043
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616144056.Y07VkmllNcYtpBwZcPbImMGiHIZ0uxW_xtmLx1jph7g@z>

> diff --git a/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh
> @@ -0,0 +1,77 @@
> [...]
> +    runHook prePnpmInstall
> +
> +    echo "Final pnpm config:"
> +    pnpm config list
> +    echo
> +
> +    if ! pnpm install \
> +        --reporter append-only \

It is up to yo to integrate with the others hooks, said field already has decent usage across nixpkgs. Otherwise it's just duplicating arguments across attrs.
