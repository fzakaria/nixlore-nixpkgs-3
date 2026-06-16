From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 14:31:39 +0000
Message-ID: <531657.rc3421571103@nixpkgs.nixlore.dev>
In-Reply-To: <531657.rc3421314010@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.rc3421314010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421571103
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616143139.xzo_nAV6HCesIWsUOW9W7RVI-8mR11QXqyQ5qUsQ6G8@z>

> diff --git a/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-cache/pnpm-cache-config-hook.sh
> @@ -0,0 +1,77 @@
> [...]
> +    popd
> +
> +    echo "Found 'pnpm' with version '$pnpmVersion'"
> +
> +    export npm_config_arch="@npmArch@"
> +    export pnpm_config_arch="@npmArch@"
> +    export npm_config_platform="@npmPlatform@"
> +    export pnpm_config_platform="@npmPlatform@"

Well technically the npm_ ones are still needed for pnpm < 11. I don't think the ones prefixed with pnpm_ do anything though, but it needs testing both here and for fetchPnpmDeps.
