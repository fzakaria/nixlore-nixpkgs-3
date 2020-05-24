From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Request ZFS/LUKS passwords via Plymouth
Date: Sun, 24 May 2020 19:18:13 +0000
Message-ID: <88789.rc429666555@nixpkgs.nixlore.dev>
In-Reply-To: <88789.rc429665210@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev> <88789.rc429665210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789#discussion_r429666555
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -116,19 +111,40 @@ source @earlyMountScript@
>  mkdir -p /tmp
>  mkfifo /tmp/stage-1-init.log.fifo
>  logOutFd=8 && logErrFd=9
> +
> +# askPassword <prompt>
> +askPassword() {
> +    # Ensure that we don't reset the echo flag.
> +    curStatus=`stty -g`

Not really. It was an arbitrary decision, I just so happened to feel like using backticks there :p
