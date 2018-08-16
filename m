From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lightdm: enable the accounts daemon to find dbus interface
Date: Thu, 16 Aug 2018 13:27:54 +0000
Message-ID: <45107.rc210594822@nixpkgs.nixlore.dev>
In-Reply-To: <45107.rc210567640@nixpkgs.nixlore.dev>
References: <45107@nixpkgs.nixlore.dev> <45107.rc210567640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45107#discussion_r210594822
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/accountsservice.nix b/nixos/modules/services/desktops/accountsservice.nix
> @@ -36,11 +36,14 @@ with lib;
> [...]
> -    systemd.services.accounts-daemon= {
> +    systemd.services.accounts-daemon = {
>  
>        wantedBy = [ "graphical.target" ];
>  
> -    } // (mkIf (!config.users.mutableUsers) {
> +      # Accounts daemon looks for dbus interfaces in $XDG_DATA_DIRS/accountsservice
> +      environment.XDG_DATA_DIRS = "/run/current-system/sw/share";

Hm, shouldn't systemd system services run in an environment that has `XDG_DATA_DIRS` set appropriately for the current system? I'm surprised more things don't break if that not true.
