From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbmuxd service: init
Date: Wed, 18 Oct 2017 01:01:50 +0000
Message-ID: <30518.rc145294917@nixpkgs.nixlore.dev>
In-Reply-To: <30518.patch.2d019b3de374@nixpkgs.nixlore.dev>
References: <30518@nixpkgs.nixlore.dev> <30518.patch.2d019b3de374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30518#discussion_r145294917
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/usbmuxd.nix b/nixos/modules/services/hardware/usbmuxd.nix
> @@ -0,0 +1,25 @@
> [...]
> +      needed for transferring data from and to iOS devices (see ifuse). Also
> +      this may enable plug-n-play tethering for iPhones.
> +    '';
> +  };
> +
> +  config = mkIf config.services.usbmuxd.enable {
> +    systemd.services.usbmuxd = {
> +      description = "usbmuxd";

Does this need to run as root? Have you tested your system with this module enabled?
