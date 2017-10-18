From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbmuxd service: init
Date: Wed, 18 Oct 2017 20:29:12 +0000
Message-ID: <30518.rc145532543@nixpkgs.nixlore.dev>
In-Reply-To: <30518.patch.2d019b3de374@nixpkgs.nixlore.dev>
References: <30518@nixpkgs.nixlore.dev> <30518.patch.2d019b3de374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30518#discussion_r145532543
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/usbmuxd.nix b/nixos/modules/services/hardware/usbmuxd.nix
> @@ -2,24 +2,73 @@
> [...]
>        description = "usbmuxd";
>        wantedBy = [ "multi-user.target" ];
>        unitConfig.Documentation = "man:usbmuxd(8)";
> -      serviceConfig.ExecStart = "${pkgs.usbmuxd}/bin/usbmuxd -f";
> +      serviceConfig = {
> +        # Trigger the udev rule manually. This doesn't require replugging the
> +        # device when first enabling the option to get it to work
> +        ExecStartPre = "${pkgs.libudev}/bin/udevadm trigger -s usb -a idVendor=${apple}";

The effect of this is quiet small, but I think it's worth it for the additional magic: It makes the iOS device connect automatically when the device is connected already upon enabling this service<s> or `cfg.group` is changed</s>.
