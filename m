From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Sat, 18 May 2019 16:19:45 +0000
Message-ID: <60422.rc285347787@nixpkgs.nixlore.dev>
In-Reply-To: <60422.rc279574373@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.rc279574373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r285347787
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

Good point, re-applied.
