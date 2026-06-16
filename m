From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 14:02:47 +0000
Message-ID: <531657.rc3421355328@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.f3a36b2a6266@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.f3a36b2a6266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421355328
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616140247.GI3b1cUSR14Hp7gY9oD1SmZnzA_wJfrPt4mRbWHbDk8@z>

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

Should also support the [`pnpmWorkspaces` variable](https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm-workspaces). 
https://github.com/NixOS/nixpkgs/blob/09fc485c059d60a8ec7ae4381b8452d9302461ab/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh#L23
