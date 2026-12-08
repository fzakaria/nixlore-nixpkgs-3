From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Tue, 08 Dec 2026 06:25:01 +0000
Message-ID: <555390.rc4836785375@nixpkgs.nixlore.dev>
In-Reply-To: <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4836785375
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208062501.dT7JEBzTP_Y5_GWXejRTVay8PTrcmWmczGoSCooBGh0@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,495 @@
> [...]
> +    llvmPackages = llvmPackages_23;
> +  },
> +}:
> +
> +let
> +  inherit (buildPackages.rustPackages_1_100) rustc;
> +  inherit (buildPackages.rustPackages_1_100.rustPlatform) rustLibSrc;
> +  inherit (pkgsBuildBuild.rustPackages_1_100) cargo;

Bun rebuilds `std` for the requested target. Use build-machine Rust for compilation and vendoring, and drop the unused `rustPlatform` argument above.

```suggestion
  inherit (pkgsBuildBuild.rustPackages_1_100) cargo rustc rustPlatform;
  inherit (rustPlatform) rustLibSrc;
```
