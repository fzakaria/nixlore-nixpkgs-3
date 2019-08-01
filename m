From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim module: init at 0.3.4
Date: Thu, 01 Aug 2019 00:11:50 +0000
Message-ID: <62938.rc309480179@nixpkgs.nixlore.dev>
In-Reply-To: <62938.patch.01143e41c699@nixpkgs.nixlore.dev>
References: <62938@nixpkgs.nixlore.dev> <62938.patch.01143e41c699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62938#discussion_r309480179
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -0,0 +1,26 @@
> [...]
> +        using the EDITOR environment variable.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.defaultEditor {
> +    environment.systemPackages = [ pkgs.neovim ];
> +    environment.variables = { EDITOR = mkOverride 900 "nvim"; };

I personally don't think it's worth having an option just for this. However if this module gained a way to configure neovim as described [in the manual](https://nixos.org/nixpkgs/manual/#users-guide-to-vim-pluginsaddonsbundlesscripts-in-nixpkgs), with options documenting the possible customizations, this would be much more worthwhile.
