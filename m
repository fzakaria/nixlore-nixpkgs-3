From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Fri, 27 Mar 2020 16:38:01 +0000
Message-ID: <78827.rc399395502@nixpkgs.nixlore.dev>
In-Reply-To: <78827.patch.1502b220eec2@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev> <78827.patch.1502b220eec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#discussion_r399395502
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/azure-new/examples/basic/system.nix b/nixos/maintainers/scripts/azure-new/examples/basic/system.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  services.openssh.passwordAuthentication = false;
> +  programs.mosh.enable = true;
> +
> +  security.sudo.wheelNeedsPassword = false;
> +    
> +  environment.systemPackages = with pkgs; [
> +    git neovim jq file htop ripgrep cachix wget curl tmux zsh

I was say that some of these are none standard. And for zsh, you will probably want to set that on a user's shell.
```suggestion
    git neovim jq file htop ripgrep wget curl
```
