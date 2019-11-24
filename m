From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Sun, 24 Nov 2019 22:55:28 +0000
Message-ID: <72060.rc349953817@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340299454@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340299454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r349953817
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/sanoid/default.nix b/pkgs/tools/backup/sanoid/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/etc/sanoid"
> +    cp sanoid.defaults.conf "$out/etc/sanoid/sanoid.defaults.conf"
> +    # Hardcode path to default config
> +    substitute sanoid "$out/bin/sanoid" \
> +      --replace "\$args{'configdir'}/sanoid.defaults.conf" "$out/etc/sanoid/sanoid.defaults.conf" \
> +      --replace /sbin/zfs "${zfs}/bin/zfs" \
> +      --replace /sbin/zpool "${zfs}/bin/zpool" \

I applied the patches in https://github.com/jimsalterjrs/sanoid/pull/399 and https://github.com/jimsalterjrs/sanoid/pull/451, and then added both `/run/booted-system/sw/bin` and `${zfs}/bin`  (in that order) to `PATH` using a wrapper. This will make sanoid use the correct version on NixOS, while still having a fallback for other OSes. I also put all the other dependencies first in `PATH` so they don't get pulled from `/run/booted-system/sw/bin`.
