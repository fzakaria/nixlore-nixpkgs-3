From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-ga: fix working guest-shutdown
Date: Fri, 10 Aug 2018 16:59:21 +0000
Message-ID: <44836.rc209323658@nixpkgs.nixlore.dev>
In-Reply-To: <44836.rc209064622@nixpkgs.nixlore.dev>
References: <44836@nixpkgs.nixlore.dev> <44836.rc209064622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44836#discussion_r209323658
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -93,6 +93,12 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace ./qga/commands-posix.c \
> +      --replace '"/sbin/shutdown"' '"/run/current-system/sw/bin/shutdown"' \
> +      --replace '"/sbin/hwclock"' '"/run/current-system/sw/bin/hwclock"'
> +  '';
> +

You can add a `execle("/run/current-system/sw/bin/shutdown, ....);` right after: https://github.com/qemu/qemu/blob/master/qga/commands-posix.c#L106
This would then be executed when `/sbin/shutdown` fails.
