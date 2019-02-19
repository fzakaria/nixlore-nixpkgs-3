From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 11:23:48 +0000
Message-ID: <56046.rc257997394@nixpkgs.nixlore.dev>
In-Reply-To: <56046.rc257991728@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev> <56046.rc257991728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#discussion_r257997394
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

More concretely, my Lenovo laptop shipped with Thunderbolt 3 security enabled by default, rendering the ports inoperable without a daemon like `bolt` or manual fiddling with the `tbtadm` tool.

GNOME users would expect the Settings dialog to work to enable these devices.
