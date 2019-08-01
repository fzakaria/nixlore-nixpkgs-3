From: "matoruru" <matoruru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim module: init at 0.3.4
Date: Thu, 01 Aug 2019 16:35:36 +0000
Message-ID: <62938.rc309790803@nixpkgs.nixlore.dev>
In-Reply-To: <62938.rc309480179@nixpkgs.nixlore.dev>
References: <62938@nixpkgs.nixlore.dev> <62938.rc309480179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62938#discussion_r309790803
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

But I noticed about this:

> You don't need a separate module for setting these options. You can just put
> 
> ```nix
> { pkgs, ... }: {
>   environment.systemPackages = [ pkgs.neovim ];
>   environment.variables.EDITOR = "nvim";
> }
> ```
> 
> in your `configuration.nix` with the same effect

And I tried this:

```
environment.variables.EDITOR = "aaaaaaaaaaaaaaa";
```

this has done with no error of course. I think it is **unsafe**. if we set both emacs and vim to be the default editor Nix is going to give an error as you said, but it is **safe**.
