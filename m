From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Sat, 03 Nov 2018 17:42:40 +0000
Message-ID: <49671.rc230562235@nixpkgs.nixlore.dev>
In-Reply-To: <49671.rc230561848@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev> <49671.rc230561848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#discussion_r230562235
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

I was split about that, will change.
It's necessary because bcachefs filesystems can consist of multiple devices and are then only mountable like `/dev/sdx1:/dev/sdy1`. That then ends up in the device attribute of the filesystem. As far as I can tell the string is only used for information to the user and for mounting - and here, for checking for the device presence. Of course that's not a valid device, so we separate it into its constituents beforehand.
