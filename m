From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Mon, 05 Nov 2018 01:52:50 +0000
Message-ID: <49671.rc230617793@nixpkgs.nixlore.dev>
In-Reply-To: <49671.rc230561848@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev> <49671.rc230561848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#discussion_r230617793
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

Good news, I talked to Kent (the bcachefs author) and apparently he is going to add a mount helper to bcachefs-tools, which means filesystems will be mountable by their UUID. This eliminates the need of any changes to ´stage-1-init.sh´ at all. When that lands, I'll try and add a conversion from the colon-separated device string to the UUID to ´nixos-generate-config´ (if multidevices can still be mounted like that then). We'll also have to wait for the timeouts until bcachefs is updated to that point, but that's a fair price to pay for leaving everything as is, I think.
Only if someone feels it would be advisable to check for the existence of devices of a multi-device bcachefs filesystem before trying to mount it would it be advisable to implement the discussed separate device list.
