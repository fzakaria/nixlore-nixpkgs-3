From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbmuxd service: init
Date: Sat, 21 Oct 2017 20:31:29 +0000
Message-ID: <30518.rc146114894@nixpkgs.nixlore.dev>
In-Reply-To: <30518.rc146105914@nixpkgs.nixlore.dev>
References: <30518@nixpkgs.nixlore.dev> <30518.rc146105914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30518#discussion_r146114894
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/usbmuxd.nix b/nixos/modules/services/hardware/usbmuxd.nix
> @@ -0,0 +1,74 @@
> [...]
> +        Enable the usbmuxd ("USB multiplexing daemon") service. This daemon is
> +        in charge of multiplexing connections over USB to an iOS device. This is
> +        needed for transferring data from and to iOS devices (see ifuse). Also
> +        this may enable plug-n-play tethering for iPhones.
> +      '';
> +    };
> +
> +    user = mkOption {

usbmuxd does not create any files in the filesystem (other than a socket and a pid file at runtime). The reason I added a user option is because usbmuxd has a specific argument for that (-U). I don't think there's any point in making the group configurable.
