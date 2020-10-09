From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Startx: Implement xserverArgs, improve logfile location
Date: Fri, 09 Oct 2020 07:52:50 +0000
Message-ID: <80272.rc502250721@nixpkgs.nixlore.dev>
In-Reply-To: <80272.patch.c05f8c1a278e@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev> <80272.patch.c05f8c1a278e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272#discussion_r502250721
X-GitHub-Login: doronbehar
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

I'm a bit confused, isn't the default after all previous changes `/var/log/xorg`?
