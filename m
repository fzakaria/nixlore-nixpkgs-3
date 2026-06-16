From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 13:57:29 +0000
Message-ID: <531657.rc3421314010@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421314010
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616135729.6ntLEIFsBxMSlfx9FcLMLHL_BmTFSVZMNOcSfygqO1s@z>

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

Should add a note that these will be removed soon, at least the npm ones.
