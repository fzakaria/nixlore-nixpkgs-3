From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Do not kill udev during boot
Date: Wed, 09 May 2018 16:51:53 +0000
Message-ID: <40230.rc187104898@nixpkgs.nixlore.dev>
In-Reply-To: <40230.patch.1dd7057c699e@nixpkgs.nixlore.dev>
References: <40230@nixpkgs.nixlore.dev> <40230.patch.1dd7057c699e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40230#discussion_r187104898
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -74,6 +74,32 @@ ln -s /proc/mounts /etc/mtab # to shut up mke2fs
> [...]
> +            echo -n "."
> +            try=$((try - 1))
> +        done
> +        echo
> +        [ $try -ne 0 ]
> +    fi
> +}
> +

This file looks like you just moved  `waitDevice()` around without making any real change. What's the point?
