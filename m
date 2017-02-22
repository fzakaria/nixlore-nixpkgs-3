From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VIM: module
Date: Wed, 22 Feb 2017 23:03:58 +0000
Message-ID: <23089.rc102598283@nixpkgs.nixlore.dev>
In-Reply-To: <23089.r23358789@nixpkgs.nixlore.dev>
References: <23089@nixpkgs.nixlore.dev> <23089.r23358789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23089#discussion_r102598283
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
> +      environment.systemPackages = [ pkgs.vimnox ];

I was talking about a configurable [package option](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/editors/emacs.nix#L48) used by the rest of the module, `pkgs.vim` is fine as a default.
