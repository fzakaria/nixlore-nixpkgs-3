From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Tue, 28 Jan 2020 19:46:49 +0000
Message-ID: <78090.rc372018876@nixpkgs.nixlore.dev>
In-Reply-To: <78090.rc369749627@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev> <78090.rc369749627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#discussion_r372018876
X-GitHub-Login: matthewbauer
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

I thought this would be handled in the activation script:

https://github.com/NixOS/nixpkgs/blob/staging/nixos/modules/system/activation/activation-script.nix#L184-L198
