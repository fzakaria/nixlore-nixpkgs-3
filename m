From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Mon, 03 Feb 2020 21:29:30 +0000
Message-ID: <78090.rc374351303@nixpkgs.nixlore.dev>
In-Reply-To: <78090.rc369749627@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev> <78090.rc369749627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#discussion_r374351303
X-GitHub-Login: DavHau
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

On rpi3 I'm also experiencing sshd crashing with `Missing privilege separation directory: /var/empty`. Only on the first boot. If i reboot once, it's fine.
On the first boot when it's not working `dmesg | grep /var/empty` gives me:
```
[    8.485396] stage-2-init: mkdir: cannot create directory '/var/empty': No space left on device
[    8.536393] stage-2-init: find: '/var/empty': No such file or directory
[    8.545242] stage-2-init: chmod: cannot access '/var/empty': No such file or directory
[    8.556068] stage-2-init: chown: cannot access '/var/empty': No such file or directory
```
Seems like there is no space left on the sd card at this point? Maybe because resizing hasn't have happened yet?
On the second boot there is nothing in dmesg related to `/var/empty`.
Should i open a bug report for this?
