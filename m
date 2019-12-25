From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Wed, 25 Dec 2019 15:26:08 +0000
Message-ID: <76185.rc361321804@nixpkgs.nixlore.dev>
In-Reply-To: <76185.patch.0f642136c945@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.patch.0f642136c945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361321804
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/xow.nix b/nixos/modules/services/hardware/xow.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    users.groups.uinput = {};
> +
> +    services.udev.packages = lib.singleton (pkgs.writeTextFile {
> +      name = "xow-uinput-rules";
> +      destination = "/etc/udev/rules.d/99-uinput.rules";
> +      text = ''
> +        SUBSYSTEM=="misc", KERNEL=="uinput", MODE="0660", GROUP="uinput", OPTIONS+="static_node=uinput"

Since this is not specific to `xow` I think a separate module is a good idea. So how about a module in `services/hardware/uinput.nix` adding an option `hardware.uinput` which adds the `uinput` group, sets this udev rule with `services.udev.extraRules` (simpler than with `*.packages`), and sets `boot.kernelModules = [ "uinput" ]` (apparently this is needed sometimes, see the `steam-hardware.nix` module). Then both the `xow` module and the `steam-hardware.nix` one can enable this option. And then finally, this module can create a user with name `xow` being part of the `uinput` group, to be used for running this service.
