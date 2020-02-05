From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use overlayfs by default for netboot and iso
Date: Wed, 05 Feb 2020 00:21:32 +0000
Message-ID: <35188.rc374998343@nixpkgs.nixlore.dev>
In-Reply-To: <35188.patch.0c20feb231eb@nixpkgs.nixlore.dev>
References: <35188@nixpkgs.nixlore.dev> <35188.patch.0c20feb231eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35188#discussion_r374998343
X-GitHub-Login: infinisil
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

Here's some sed magic to do the same with a bunch of chars and head-scratching saved:
```suggestion
    local optionsPrefixed="$(sed -E 's#\<(lowerdir|upperdir|workdir)=#\1=/mnt-root#g' <<< "$optionsFiltered")"
```
