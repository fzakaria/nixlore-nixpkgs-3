From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Sat, 03 Nov 2018 17:30:16 +0000
Message-ID: <49671.rc230561848@nixpkgs.nixlore.dev>
In-Reply-To: <49671.patch.482228919c80@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev> <49671.patch.482228919c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#discussion_r230561848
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

if device is changing from a single item to multiple, it should probably be renamed to devices
