From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/i2c: add displays.enable option, use it in dux-shell and ddccontrol
Date: Thu, 31 Dec 2026 13:20:41 +0000
Message-ID: <608695.rc5109472970@nixpkgs.nixlore.dev>
In-Reply-To: <608695.rc5084012472@nixpkgs.nixlore.dev>
References: <608695@nixpkgs.nixlore.dev> <608695.rc5084012472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608695#discussion_r5109472970
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Done.
