From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pkgs.nixos function
Date: Mon, 18 Dec 2017 09:05:14 +0000
Message-ID: <32422.rc157429006@nixpkgs.nixlore.dev>
In-Reply-To: <32422.rc157372170@nixpkgs.nixlore.dev>
References: <32422@nixpkgs.nixlore.dev> <32422.rc157372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32422#discussion_r157429006
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19467,6 +19467,49 @@ with pkgs;
> [...]
> +   *              call this function, unless you have included a module
> +   *              that overrides NixPkgs.
> +   */
> +  nixosEvaluate = { modules, system ? super.system }:
> +    import (pkgs.path + "/nixos/lib/eval-config.nix") {
> +      inherit modules system;
> +      pkgs = self;
> +    };

`nixos/default.nix` defines three shortcuts, `system`, `vm` and `vmWithBootLoader`.

Adding `system` overloads the meaning of 'system' for (at least?) the third time. It can already mean 'system architecture' or `config.system`.

The `vm` shortcut seems arbitrary, because `vm` is only one of a number of useful attributes in `config.system.build`. `vmWithBootloader` is redundant because it only defines an option.
Also, these vm shortcuts may cause the configuration to be evaluated more than once, even when you're invoking `nixosEvaluate` only once. This can be surprising. For example, when you write a function that returns `vm` and `config`, that looks very reasonable, but `config` does not actually correspond to the configuration of `vm`.

I prefer to keep this function clean. Perhaps, maybe, something like `let result = ...eval-config...; in result // { inherit (result.config.system) build; }` might be future proof and unsurprising, but only if you agree.
