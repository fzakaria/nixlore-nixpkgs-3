From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/i2c: add displays.enable option, use it in dux-shell and ddccontrol
Date: Tue, 29 Dec 2026 09:18:25 +0000
Message-ID: <608695.rc5084012472@nixpkgs.nixlore.dev>
In-Reply-To: <608695.patch.9eed7ac00a8b@nixpkgs.nixlore.dev>
References: <608695@nixpkgs.nixlore.dev> <608695.patch.9eed7ac00a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608695#discussion_r5084012472
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229091825.gBX0HxlbSFZl47k8EBEL81ZCKaxl5xlq2lPaVgz8e3c@z>

> diff --git a/nixos/modules/hardware/i2c.nix b/nixos/modules/hardware/i2c.nix
> @@ -23,28 +23,41 @@ in
> [...]
> +          '';
> +          destination = "/etc/udev/rules.d/70-i2c.rules";
> +        }
> +      );
> +    })
> +
> +    (lib.mkIf cfg.displays.enable {
> +      services.udev.packages = [ pkgs.ddcutil ];

The text you wrote in the commit message:

> The new option uses the udev rule shipped by ddcutil, which grants access to the buses of PCI graphics cards.

Would be better of here instead of at the commit message. Also would be nice to mention that `i2c` group is not named in that `60-ddcutil-i2c.rules` file.
