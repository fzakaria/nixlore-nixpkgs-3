From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Sun, 04 Nov 2018 23:50:52 +0000
Message-ID: <49671.rc230611206@nixpkgs.nixlore.dev>
In-Reply-To: <49671.rc230561848@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev> <49671.rc230561848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#discussion_r230611206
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

I tested bcachefs some more and it turns out you can't mount multidevs with colons in the device name. This means there is probably going to be some change from upstream to how multidevs are specified.
Considering that, I suggest only separating when `:` is followed by `/` for now and accepting the long wait times for the rare case that someone actually wants to mount a device using a path with a directory name ending in `:`. Is it wiser to do the parsing in Nix and pass a separate device list for waiting or to add this logic to the shell script?
