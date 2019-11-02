From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Sat, 02 Nov 2019 12:42:23 +0000
Message-ID: <72060.rc341809958@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340299454@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340299454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r341809958
X-GitHub-Login: deliciouslytyped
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

Ah, I see. Shouldn't we change PATH to use that then though - as opposed to poking the guts of upstream? I feel like this should be some FAQ entry instead of me asking in a dark corner of some issue. :D

How could the case of manual reloading be handled? Sounds like an insidious corner case for a long running system, though I guess you should have monitoring for your backups...
