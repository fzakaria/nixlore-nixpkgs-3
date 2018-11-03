From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Sat, 03 Nov 2018 19:29:50 +0000
Message-ID: <49671.rc230565306@nixpkgs.nixlore.dev>
In-Reply-To: <49671.rc230561848@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev> <49671.rc230561848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#discussion_r230565306
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -82,22 +82,28 @@ waitDevice() {
> [...]
> -        done
> -        echo
> -        [ $try -ne 0 ]
> -    fi
> +
> +    local IFS=':' # separate multiple devices using field splitting
> +
> +    for device in $device

bcachefs seems to handle this case correctly.
Unfortunately, I'm having trouble finding / understanding [the code that ensures that](https://evilpiepirate.org/git/bcachefs.git/tree/fs/bcachefs/fs.c?id=c0f1098d4d6e0003e91da47695bcd8f06bb60797#n1573).
Ideally I would like to emulate the responsible logic instead of rolling my (probably flawed) own.

It seems to me we have to do the same parsing either way, be it in Nix (and passing the device list) or in the shell script.

The only alternative I can think of would be requiring the user to manually specify the devices that are part of a bcachefs filesystem, and either changing the type of `config.fileSystems.[filesystem].device` to accommodate that list (cleaner) or using a separator without `:`'s collision problems, like `\n` (less invasive).

Finally, though suboptimal, we could drop waiting for bcachefs devices with `:`s in the path entirely with relatively small changes to `stage-1-init.sh`, or accept that multi-device filesystems will just have to time out before being mounted.
