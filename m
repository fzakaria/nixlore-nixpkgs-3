From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 11:13:45 +0000
Message-ID: <56046.rc257994163@nixpkgs.nixlore.dev>
In-Reply-To: <56046.rc257991728@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev> <56046.rc257991728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#discussion_r257994163
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -151,6 +151,7 @@ in {
>      services.colord.enable = mkDefault true;
>      services.packagekit.enable = mkDefault true;
>      hardware.bluetooth.enable = mkDefault true;
> +    services.hardware.bolt.enable = mkDefault true;

I think so; otherwise the Thunderbolt Settings panel in GNOME is completely broken and shows a misleading error message.

Bolt is enabled by default in Fedora. It is not enabled by default in Arch or SuSE, which appears to have confused users, based on Reddit and forum threads I found when trying to fix this issue myself.

And my understanding is that the daemon is only actually started [when udev sees a thunderbolt device is connected](https://gitlab.freedesktop.org/bolt/bolt/blob/0.7/data/90-bolt.rules#L13-14), so the impact should be minimal on other systems.
