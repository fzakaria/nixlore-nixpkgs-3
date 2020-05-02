From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Sat, 02 May 2020 09:24:07 +0000
Message-ID: <86376.rc418935781@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc418418337@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc418418337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r418935781
X-GitHub-Login: flokli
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

The documentation is in `doc/languages-frameworks/go.xml`, it'd need to be updated to use `vendorSha256` instead of `modSha256`, and should explain what happens if it's unset.

As for release notes, a small explanation inside `sec-release-20.09-incompatibilities` of `nixos/doc/manual/release-notes/rl-2009.xml` explaining how this had changed, referring to the documentation should be enough.

People using stable and updating to the next release need to have some explanation when tooling changes.
