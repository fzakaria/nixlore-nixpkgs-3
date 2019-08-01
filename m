From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim module: init at 0.3.4
Date: Thu, 01 Aug 2019 17:29:44 +0000
Message-ID: <62938.rc309812816@nixpkgs.nixlore.dev>
In-Reply-To: <62938.rc309480179@nixpkgs.nixlore.dev>
References: <62938@nixpkgs.nixlore.dev> <62938.rc309480179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62938#discussion_r309812816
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

> Yes both "nvim" and "aaaaaaaaaaaaaaa" are not special as you said. So I thought we need some constraints to set defaultEditor safely.

Ah right, I mixed something up there
