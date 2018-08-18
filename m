From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zsh: Adds enableGlobalCompInit option
Date: Sat, 18 Aug 2018 17:07:17 +0000
Message-ID: <45281.rc211081135@nixpkgs.nixlore.dev>
In-Reply-To: <45281.patch.4e365aa4539c@nixpkgs.nixlore.dev>
References: <45281@nixpkgs.nixlore.dev> <45281.patch.4e365aa4539c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45281#discussion_r211081135
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -87,6 +87,15 @@ in
>          type = types.bool;
>        };
>  
> +
> +      enableGlobalCompInit = mkOption {
> +        default = cfg.enableCompletion;
> +        description = ''
> +          Enable execution of compinit call for all interactive zsh shells.

Can you add, that this option can be used, if the user wants to extend its `fpath`.
