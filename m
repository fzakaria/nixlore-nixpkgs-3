From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Fri, 27 Mar 2020 19:07:20 +0000
Message-ID: <78827.rc399482485@nixpkgs.nixlore.dev>
In-Reply-To: <78827.rc399395502@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev> <78827.rc399395502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#discussion_r399482485
X-GitHub-Login: colemickens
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

Hm, this is only meant to be an example from which someone else can start and customize their own image. I'd prefer to just remove all of the extra packages to leave this as minimal as possible, while still functional (hence the sudo line, for example; adding it to the module would potentially change the security settings of existing users, but its okay for the example image).
