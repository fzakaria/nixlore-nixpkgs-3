From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Tue, 29 Oct 2019 20:10:14 +0000
Message-ID: <72060.rc340299454@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r340299454
X-GitHub-Login: tilpner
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

These should be calling the `/run/booted-system/sw/bin` equivalents to prevent kernel/user version mismatches. Unfortunately, that breaks the package for Nix-on-other-Linux systems.
