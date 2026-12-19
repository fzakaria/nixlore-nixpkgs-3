From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dux-edit: init at 2.2.1
Date: Sat, 19 Dec 2026 20:00:04 +0000
Message-ID: <604582.rc4989689290@nixpkgs.nixlore.dev>
In-Reply-To: <604582.patch.393e77044871@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev> <604582.patch.393e77044871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582#discussion_r4989689290
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219200004.ydz1572MWcba0rBrYAR1xsR3RSLYzlSoPeR9Qb1eHqk@z>

> diff --git a/nixos/modules/programs/dux-edit.nix b/nixos/modules/programs/dux-edit.nix
> @@ -0,0 +1,76 @@
> [...]
> +        {
> +          DuxForge.src = pkgs.fetchFromGitHub {
> +            owner = "duxlabs-dev";
> +            repo = "dux-plugins";
> +            rev = "8721d2b15303006a670d24ea4f92d50bf601260c";
> +            hash = "sha256-Dt9dlYWm8hUNk3sjxQwHkD8UAAuJ5HXRviXrUtyhgW4=";
> +          } + "/DuxForge";
> +        }

Oh, so you're using an LLM to write your code? I know that because that's the kind of code suggestion my LLM gave me today. I then told it the same thing I'll tell you: Nobody wants to use NixOS this way. You really don't want half-baked derivations injected into your program modules. What you want is a plugin system similar to [Nushell Plugins](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/nu/nushell) in `nixpkgs` or, for example the style [nixvim](https://github.com/nix-community/nixvim/tree/main/plugins) uses. It's just a suggestion. I used the `nixpkgs` plugins system for `nushell`  as template for my plugin system for wezterm. A plugin system for your application would be a great addition, if it's elegant for the user. Please. You want this to be merged, and even if I can't just block you because there are higher-ranked maintainers, the idea is that we write a module that we expect others to use. Other NixOS users expect a NixOS plugin system to be usable.
```nix
example = [
pkgs.plugin1
pkgs.plugin2
pkgs.plugin3
];
```
Look. I really try to be kind. But I'm not good at it. @thunze knows. Back to the topic: If you implement the plugin system I suggested, you'll have the big advantage that your plugins will be reproducibly buildable and testable. You want other users to know what they're adding as plugins to your programe works. If an extension system is clunky for users, they'll don't want to use it. It's a pain in the Ass to have to run an additional `sudo nixos rebuild boot` just because one of your plugins fails. :)
