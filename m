From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Tue, 08 Dec 2026 05:48:09 +0000
Message-ID: <555390.rc4836507889@nixpkgs.nixlore.dev>
In-Reply-To: <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4836507889
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208054809.3x8QYCwl4f2ybQnn1iAG2-3JnSHY5UQHORo5hmk9cVA@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,495 @@
> [...]
> +  },
> +}:
> +
> +let
> +  inherit (buildPackages.rustPackages_1_100) rustc;
> +  inherit (buildPackages.rustPackages_1_100.rustPlatform) rustLibSrc;
> +  inherit (pkgsBuildBuild.rustPackages_1_100) cargo;
> +  llvmPackages = buildPackages.llvmPackages_23;

Keeping the platform prefix makes things a lot clearer throughout.
```suggestion
  buildLlvmPackages = buildPackages.llvmPackages_23;
```
