From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Wed, 13 May 2020 09:31:32 +0000
Message-ID: <86376.rc424302666@nixpkgs.nixlore.dev>
In-Reply-To: <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r424302666
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -13,12 +13,12 @@
> [...]
> -# modSha256 is the sha256 of the vendored dependencies
> +# vendorSha256 is the sha256 of the vendored dependencies
>  #
> -# CAUTION: if `null` is used as a value, the derivation won't be a
> -# fixed-output derivation but disable the build sandbox instead. Don't use
> -# this in nixpkgs as Hydra won't build those packages.
> -, modSha256
> +# if vendorSha256 is null, then we won't fetch any dependencies and # rely on the vendor folder within the source.

```suggestion
# if vendorSha256 is null, then we won't fetch any dependencies and 
# rely on the vendor folder within the source.
```
