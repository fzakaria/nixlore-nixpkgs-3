From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Thu, 18 May 2017 20:17:18 +0000
Message-ID: <25648.rc117343300@nixpkgs.nixlore.dev>
In-Reply-To: <25648.rc117303487@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev> <25648.rc117303487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#discussion_r117343300
X-GitHub-Login: LnL7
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

right, I think adding this will have the expected behaviour while keeping walters the default for the promptInit option.

```nix
{
  config = {
    # or maybe? (cfg.oh-my-zsh.theme != "")
    programs.zsh.promptInit = mkIf cfg.oh-my-zsh.enable (mkDefault "");
  };
}
```
