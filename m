From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam-hardware: add uinput to boot.kernelModules
Date: Sun, 06 Oct 2019 16:15:34 +0000
Message-ID: <70499.rc331797516@nixpkgs.nixlore.dev>
In-Reply-To: <70499.patch.1137ac77858d@nixpkgs.nixlore.dev>
References: <70499@nixpkgs.nixlore.dev> <70499.patch.1137ac77858d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70499#discussion_r331797516
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/steam-hardware.nix b/nixos/modules/hardware/steam-hardware.nix
> @@ -21,5 +21,12 @@ in
> [...]
>      ];
> +
> +    # The uinput module needs to be loaded in order to trigger the udev rules
> +    # defined in the steam package for setting permissions on /dev/uinput.
> +    #
> +    # If the udev rules are not triggered, some controllers won't work with
> +    # steam.
> +    boot.kernelModules = [ "uinput" ];

Adding this made this steam error go away:
```
Couldnt initialize virtual gamepad: Couldnt open /dev/uinput for writing
```
This is now my `/dev/uinput` permissions:
```
$ ls -al /dev/uinput 
crw-rw----+ 1 root root 10, 223 Oct  6 12:07 /dev/uinput
```

The steam controller works without steam and in the steam program itself but not in any games without this extra module. I did a test with & without this module with the game VVVVVV, and it fixed the issue (it also changed `/dev/uinput`'s permissions, so it looks like it's doing the right thing).
