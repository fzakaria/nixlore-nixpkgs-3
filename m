From: "matoruru" <matoruru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim module: init at 0.3.4
Date: Thu, 01 Aug 2019 14:20:10 +0000
Message-ID: <62938.rc309722402@nixpkgs.nixlore.dev>
In-Reply-To: <62938.rc309480179@nixpkgs.nixlore.dev>
References: <62938@nixpkgs.nixlore.dev> <62938.rc309480179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62938#discussion_r309722402
X-GitHub-Login: matoruru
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

Thank you to show me that way. But I wonder why neovim or other editors do not have the option, defaultEditor, even though emacs and vim have it.
