From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zramSwap: allow configure compression algorithm + cleanups
Date: Mon, 14 Jan 2019 17:22:17 +0000
Message-ID: <52991.rc247582047@nixpkgs.nixlore.dev>
In-Reply-To: <52991.rc247581691@nixpkgs.nixlore.dev>
References: <52991@nixpkgs.nixlore.dev> <52991.rc247581691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52991#discussion_r247582047
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -96,29 +142,34 @@ in
> [...]
> -              
> +              set -euo pipefail
> +
>                # Calculate memory to use for zram
> -              totalmem=$(${pkgs.gnugrep}/bin/grep 'MemTotal: ' /proc/meminfo | ${pkgs.gawk}/bin/awk '{print $2}')
> -              mem=$(((totalmem * ${toString cfg.memoryPercent} / 100 / ${toString cfg.numDevices}) * 1024))
> +              totalmem=$(${pkgs.gawk}/bin/awk '/MemTotal: /{print $2}' /proc/meminfo)
> +              mem=$(echo "$totalmem*${toString cfg.memoryPercent}/100.0/${toString devicesCount}*1024" | ${bc})

Otherwise gawk could also perform floating point calculation I think.
