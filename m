From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Fri, 06 Sep 2019 16:32:56 +0000
Message-ID: <57123.rc321815999@nixpkgs.nixlore.dev>
In-Reply-To: <57123.patch.fba8be494eb3@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev> <57123.patch.fba8be494eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#discussion_r321815999
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -113,7 +78,7 @@ in
>          ''
>            { allowBroken = true; allowUnfree = true; }
>          '';
> -      type = configType;
> +      type = types.opaque;

And with such a type, all the values you can set won't be visible in the manual. I really think the whole `config` type checking part should be cleanly separated as a module not tied to `pkgs`, then it can be used as `type = types.submodule (import ./path/to/config-module.nix)` here, and similarly in `pkgs`.
