From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Startx: Implement xserverArgs, improve logfile location
Date: Fri, 16 Oct 2020 23:00:19 +0000
Message-ID: <80272.rc506755526@nixpkgs.nixlore.dev>
In-Reply-To: <80272.rc502250721@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev> <80272.rc502250721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272#discussion_r506755526
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/startx.nix b/nixos/modules/services/x11/display-managers/startx.nix
> @@ -39,6 +39,10 @@ in
>        displayManager.lightdm.enable = lib.mkForce false;
>      };
>      systemd.services.display-manager.enable = false;
> +
> +    # Let Xorg use its default log location ($XDG_DATA_HOME/xorg/)

Xorg logs to `$XDG_DATA_HOME/xorg/` when run as a regular user and `/var/log/xorg` when run as root.

I enhanced the commit messages to include this info.
