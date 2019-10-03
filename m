From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-settings-daemon: move systemd config here
Date: Thu, 03 Oct 2019 02:43:42 +0000
Message-ID: <70296.rc330845091@nixpkgs.nixlore.dev>
In-Reply-To: <70296.patch.fb7b158ddaea@nixpkgs.nixlore.dev>
References: <70296@nixpkgs.nixlore.dev> <70296.patch.fb7b158ddaea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70296#discussion_r330845091
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -230,18 +230,7 @@ in
> [...]
> -        "gsd-color.target" "gsd-keyboard.target" "gsd-print-notifications.target"
> -        "gsd-datetime.target" "gsd-media-keys.target" "gsd-rfkill.target"
> -        "gsd-screensaver-proxy.target" "gsd-sound.target" "gsd-smartcard.target"
> -        "gsd-sharing.target" "gsd-wacom.target" "gsd-wwan.target"
> -      ];
> +      systemd.packages = with pkgs.gnome3; [ vino gnome-session ];
>  
>        systemd.user.targets."gnome-session-x11-services".wants = [

This one needs moving too in that case.
