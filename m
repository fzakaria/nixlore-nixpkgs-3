From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 07:30:54 +0000
Message-ID: <48637.rc248562136@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248553061@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248553061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248562136
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/tumbler.nix b/nixos/modules/services/desktops/tumbler.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [
> +      tumbler

I think tumbler uses `g_get_system_config_dirs` to find the config file. Looked in a vm I see `/run/current-system/sw/etc/xdg/tumbler` linked.
