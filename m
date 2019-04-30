From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Tue, 30 Apr 2019 10:07:44 +0000
Message-ID: <60422.rc279690706@nixpkgs.nixlore.dev>
In-Reply-To: <60422.rc279574373@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.rc279574373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r279690706
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -75,9 +75,8 @@ addEntry() {
>  
>      copyToKernelsDir "$path/kernel"; kernel=$result
>      copyToKernelsDir "$path/initrd"; initrd=$result
> -    # XXX UGLY: maybe the system config should have a top-level "dtbs" entry?
> -    dtbDir=$(readlink -m "$path/kernel/../dtbs")
> -    if [ -d "$dtbDir" ]; then
> +    dtbDir=$(readlink -m "$path/dtbs")
> +    if [ -e "$dtbDir" ]; then

Initially I had planned that this might be a single dtb file - but then uboot wouldn't be able to find it so that might be pointless.
