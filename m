From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Thu, 20 Feb 2020 01:09:08 +0000
Message-ID: <80582.rc381636887@nixpkgs.nixlore.dev>
In-Reply-To: <80582.patch.82e538430bd8@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev> <80582.patch.82e538430bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#discussion_r381636887
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -14,32 +14,57 @@ let
> [...]
> +              in all ++ (if value == null then [] else [{
> +                inherit (next) file;
> +                inherit value;
> +              }]);
> +
> +            # Gather all declarations of a value in the `nixpkgs.config` attr-set.
> +            allDeclarations = foldl
> +              (all: next: appendVal all (optCall (attrByPath path null next) finalPkgs) next)

The `optCall` in the recursive `mapAttrs` replaces the merging behavior for `{perlP,p}ackageOverrides`. Please note that I'm now using `finalPkgs` rather than `pkgs` as this seems more appropriate to me (since `finalPkgs` also takes overlays into account). If this is a wrong decision, please let me know, we probably might want to use `pkgs` rather than `finalPkgs` here.
