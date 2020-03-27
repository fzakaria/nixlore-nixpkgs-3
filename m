From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Fri, 27 Mar 2020 19:08:57 +0000
Message-ID: <78827.rc399483311@nixpkgs.nixlore.dev>
In-Reply-To: <78827.rc399395502@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev> <78827.rc399395502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#discussion_r399483311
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

maybe just leave git file htop wget and curl then. Either way, a minimal example could just suffice with only `curl`
