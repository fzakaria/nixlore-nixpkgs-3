From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Thu, 18 May 2017 19:32:21 +0000
Message-ID: <25648.rc117334134@nixpkgs.nixlore.dev>
In-Reply-To: <25648.rc117303487@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev> <25648.rc117303487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#discussion_r117334134
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -67,9 +67,7 @@ in
>        };
>  
>        promptInit = mkOption {
> -        default = ''
> -          autoload -U promptinit && promptinit && prompt walters

You're right. My problem is with how oh-my-zsh works. It changes the content of `interactiveShellInit`, which is executed *before* `promptInit`. As such, the default value will always have precedence. If I change the order and executes it *after*, another problem arises: any change I make to `promptInit` will be overriden by `oh-my-zsh`.
I compromised by putting the current default value before `interactiveShellInit` and the actual `promptInit` after.

You are right that this will always cause `walters` to be loaded, which may be undesirable.
Another more sensible solution would be to change the default value in case oh-my-zsh is used. Would you rather have that?
