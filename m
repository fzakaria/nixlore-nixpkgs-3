From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 13:54:11 +0000
Message-ID: <531657.rc3421288668@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.f4f5b4e5d41c@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.f4f5b4e5d41c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421288668
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616135411.ESDf3IuyS-ubYVLAzCBqvCzi7qXtR7Krfi9mCIYoj9U@z>

> diff --git a/pkgs/build-support/node/fetch-pnpm-cache/default.nix b/pkgs/build-support/node/fetch-pnpm-cache/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +          install -Dm644 -t "$out/nix" "$pnpmRoot/pnpm-lock.yaml"
> +
> +          runHook postInstall
> +        '';
> +
> +        dontConfigure = true;
> +        dontBuild = true;

Should probably disable `fixup` so it doesn't try to patch any shebangs or anything funny like that.
