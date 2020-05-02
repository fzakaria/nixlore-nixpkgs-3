From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Sat, 02 May 2020 06:26:56 +0000
Message-ID: <86376.rc418920335@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc418418337@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc418418337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r418920335
X-GitHub-Login: c00w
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

Where should the documentation be modified?

I only use nixpkgs unstable, so I really don't have a strong opinion about stable releases. It is going to annoying to have to keep this around for a year (2 releases rom now it'll get dropped), and I don't see why it really helps the user, they're going to have to make the migration either way, if they don't want to they can just stay on the old version. But I don't believe in or use stable so *shrug* added.
