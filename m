From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 14:35:51 +0000
Message-ID: <531657.rc3421602669@nixpkgs.nixlore.dev>
In-Reply-To: <531657.rc3421355328@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.rc3421355328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421602669
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616143551.0iRVLoH3o_w4hYQstamualeRuhex-7zJom5whKhfdSw@z>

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

As you saw in the docs, this use case is covered by `pnpmInstallFlags`.

I don't see too much value in `pnpmWorkspaces`, especially when using [pnpm's more advanced filtering](https://pnpm.io/filtering) it can look a little weird.

Apart from that, the name `pnpmWorkspaces` isn't quite accurate as the root of the pnpm project is the workspace, where as members of it are just called packages in pnpm. `pnpmPackages` sounds too ambiguous to me.
