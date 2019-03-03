From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-settings-daemon: init
Date: Sun, 03 Mar 2019 01:33:45 +0000
Message-ID: <56562.rc261848302@nixpkgs.nixlore.dev>
In-Reply-To: <56562.rc261811444@nixpkgs.nixlore.dev>
References: <56562@nixpkgs.nixlore.dev> <56562.rc261811444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56562#discussion_r261848302
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix b/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ cfg.package ];

using
```nix
environment.systemPackages = [ ... ] ++ pkgs.gnome3.corePackages;
```
and not using our gnome3 module.

But that really doesn't matter, I'll remove it from those lists.
