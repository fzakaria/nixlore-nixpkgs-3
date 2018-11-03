From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Sat, 03 Nov 2018 17:37:24 +0000
Message-ID: <49671.rc230562083@nixpkgs.nixlore.dev>
In-Reply-To: <49671.rc230561848@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev> <49671.rc230561848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#discussion_r230562083
X-GitHub-Login: grahamc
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

Not sure about this `:` stuff. I frequently pass disks in by path, and those paths often/always have colons: `/dev/disk/by-path/pci-0000:04:00.0-nvme-1-part2` I'm afraid biting the bullet and passing it in explicitly as a list would be better.
