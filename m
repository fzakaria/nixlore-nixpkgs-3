From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use overlayfs by default for netboot and iso
Date: Wed, 05 Feb 2020 09:37:44 +0000
Message-ID: <35188.rc375147589@nixpkgs.nixlore.dev>
In-Reply-To: <35188.rc374998343@nixpkgs.nixlore.dev>
References: <35188@nixpkgs.nixlore.dev> <35188.rc374998343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35188#discussion_r375147589
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -334,8 +334,10 @@ mountFS() {
>  
>      # Filter out x- options, which busybox doesn't do yet.
>      local optionsFiltered="$(IFS=,; for i in $options; do if [ "${i:0:2}" != "x-" ]; then echo -n $i,; fi; done)"
> +    # Prefix (lower|upper|work)dir with /mnt-root (overlayfs)
> +    local optionsPrefixed="$(IFS=,; for i in $optionsFiltered; do case ${i%=*} in (lowerdir|upperdir|workdir) echo -n "${i%=*}=/mnt-root${i##*=}," ;; (*) echo -n "${i}," ;; esac; done)"

Updated with slightly modified version as `<<<` doesn't seem to work in ash.
