From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VIM: module
Date: Wed, 22 Feb 2017 22:44:23 +0000
Message-ID: <23089.rc102594504@nixpkgs.nixlore.dev>
In-Reply-To: <23089@nixpkgs.nixlore.dev>
References: <23089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23089#discussion_r102594504
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/vim.nix b/nixos/modules/services/editors/vim.nix
> @@ -0,0 +1,33 @@
> [...]
> +      default = false;
> +      example = true;
> +      description = "Set VIM to be the default editor";
> +    };
> +  };
> +
> +    config = mkIf cfg.defaultEditor {
> +      environment.systemPackages = [ pkgs.vim ];

There are a bunch of different versions of vim in nixpkgs, can you include an option for the package that should be used.
