From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 01 May 2020 05:04:44 +0000
Message-ID: <86376.rc418418337@nixpkgs.nixlore.dev>
In-Reply-To: <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.patch.a0ddea1d6a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r418418337
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -13,12 +13,12 @@
> [...]
> -# CAUTION: if `null` is used as a value, the derivation won't be a
> -# fixed-output derivation but disable the build sandbox instead. Don't use
> -# this in nixpkgs as Hydra won't build those packages.
> -, modSha256
> +# if vendorSha256 is null, then we won't fetch any dependencies and # rely on the vendor folder within the source.
> +, vendorSha256
> +
> +, modSha256 ? null

This looks good so far. I would actually keep `modSha256` until after the next NixOS release. It adds a bit of bloat code temporally but helps users a lot to migrate their code. If `modSha256` is that a warning can be generated using `lib.warn` that instructs the user how to migrate to the new checksum or links to documentation. Speaking of which, these changes should be added to documentation as well as the releases notes.
