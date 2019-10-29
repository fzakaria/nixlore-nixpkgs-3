From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Tue, 29 Oct 2019 21:15:41 +0000
Message-ID: <72060.rc340329434@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340299454@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340299454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r340329434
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

i believe there are partial patches for this upstream, which should be looked into.
