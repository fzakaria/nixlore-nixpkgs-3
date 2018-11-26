From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Walabot SDK and module
Date: Mon, 26 Nov 2018 13:49:33 +0000
Message-ID: <46654.rc236260524@nixpkgs.nixlore.dev>
In-Reply-To: <46654.patch.8ef03373511b@nixpkgs.nixlore.dev>
References: <46654@nixpkgs.nixlore.dev> <46654.patch.8ef03373511b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46654#discussion_r236260524
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/walabot.nix b/nixos/modules/services/hardware/walabot.nix
> @@ -0,0 +1,46 @@
> [...]
> +      '';
> +    };
> +
> +    services.udev.packages = lib.singleton (pkgs.writeTextFile {
> +      name = "walabot-udev-rules";
> +      destination = "/etc/udev/rules.d/50-walabot.rules";
> +      text = ''
> +        SUBSYSTEM=="usb", ATTR{idVendor}=="2c9c", ATTR{idProduct}="1000", MODE="0666"

`0666` is really strong. Maybe make it `0660` and owned by a group  to which users can be added? Defaulting the group to `root` would I think make sense, and let the user define it through another configuration option, so that we don't add little-used IDs to `nixos/modules/misc/ids.nix`.

TL;DR: make it `0660 root:${cfg.group}` with the `group` option defaulting to `root`.
