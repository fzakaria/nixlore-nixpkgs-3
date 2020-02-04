From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Tue, 04 Feb 2020 00:46:13 +0000
Message-ID: <78090.rc374422135@nixpkgs.nixlore.dev>
In-Reply-To: <78090.rc369749627@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev> <78090.rc369749627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#discussion_r374422135
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix b/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
> @@ -18,14 +18,22 @@
> [...]
>      firmwareSize = 128;
> -    # This is a hack to avoid replicating config.txt from boot.loader.raspberryPi
> -    populateFirmwareCommands =
> -      "${config.system.build.installBootLoader} ${config.system.build.toplevel} -d ./firmware";
> -    # As the boot process is done entirely in the firmware partition.
> -    populateRootCommands = "";
> +    # /var/empty is needed for some services, such as sshd
> +    populateRootCommands = "mkdir -p ./files/var/empty";

Oh, that could be the root cause of this issue I guess. I would rather this gets fixed appropriately rather than patched over.

If you open a bug, it is not likely sshd-specific, but really this one issue. And please do, cc me once you do.
