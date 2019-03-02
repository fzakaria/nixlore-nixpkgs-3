From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-settings-daemon: init
Date: Sat, 02 Mar 2019 08:56:04 +0000
Message-ID: <56562.rc261819838@nixpkgs.nixlore.dev>
In-Reply-To: <56562.rc261811444@nixpkgs.nixlore.dev>
References: <56562@nixpkgs.nixlore.dev> <56562.rc261811444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56562#discussion_r261819838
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

We did, it was just hidden:
https://github.com/NixOS/nixpkgs/blob/9dd81f9389c886226796613794776b712c1255ad/pkgs/desktops/pantheon/default.nix#L30
https://github.com/NixOS/nixpkgs/blob/2fcb11a2442b27834db87b2f62511037c31b5e36/pkgs/desktops/gnome-3/default.nix#L30
