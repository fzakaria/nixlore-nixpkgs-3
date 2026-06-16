From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 13:59:28 +0000
Message-ID: <531657.rc3421330276@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.f3a36b2a6266@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.f3a36b2a6266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421330276
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616135928.Z2-POAwDNlD3jUoJanMJKypdzME-3VTaFruVgQQwu2Y@z>

> diff --git a/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh
> @@ -0,0 +1,77 @@
> [...]
> +    echo "Final pnpm config:"
> +    pnpm config list
> +    echo
> +
> +    if ! pnpm install \
> +        --reporter append-only \
> +        --ignore-scripts \
> +        "${pnpmInstallFlags[@]}" \

Should add an assertion and error message that `structuredAttrs` must be enable to use this hook.
