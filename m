From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Thu, 14 Mar 2019 21:25:56 +0000
Message-ID: <21268.rc265772699@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r265772699
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -113,6 +122,18 @@ let
> [...]
> +  # itself. As such, it is the only semi-acceptable use of `__targetPackages`.
> +  #
> +  # Note that if `__targetPackages` is `{}`, then we know there is no successor
> +  # stage, so we don't need to apply this. This is a small half-measure to help
> +  # catch improperly *using* wrappers from `pkgs` instead of `buildPackages`.
> +  buildWrappers = self: super:
> +    if targetPackages == {}
> +    then {};

syntax
