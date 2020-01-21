From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Tue, 21 Jan 2020 04:26:39 +0000
Message-ID: <78090.rc368806572@nixpkgs.nixlore.dev>
In-Reply-To: <78090.patch.febcf75be6a8@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev> <78090.patch.febcf75be6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#discussion_r368806572
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix b/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
> @@ -20,12 +20,23 @@
>      firmwareSize = 128;
>      # This is a hack to avoid replicating config.txt from boot.loader.raspberryPi
>      populateFirmwareCommands =
> -      "${config.system.build.installBootLoader} ${config.system.build.toplevel} -d ./firmware";
> +      "${config.system.build.installBootLoader} ${config.system.build.toplevel} -d ./";

Why is this line even necessary?

As far as I can tell, it only runs for the initial SD card image build... and yet, my bootloader is properly configured everytime that I update the system, so I don't understand what this is doing one-time that is needed?
