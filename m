From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Tue, 29 Oct 2019 21:41:30 +0000
Message-ID: <72060.rc340339760@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc340299454@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc340299454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r340339760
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

@deliciouslytyped Looking them up in `PATH` is very different from using those in `/run/booted-system/sw/bin`. Here's what could go wrong:

1. User upgrades system with `nixos-rebuild switch`, zfs changes from 0.8 to 0.9
2. 0.8 modules are still loaded, but 0.9 tools are now in `PATH`
3. User calls zfs/zpool, but there is some incompatibility between 0.8 and 0.9, and something breaks

There is no guarantee that mismatched versions will cooperate. Using `/run/booted-system/sw/bin` prevents this because it doesn't change on a `nixos-rebuild switch`, but instead has the versions the system booted with. This should ensure compatibility unless the user manually reloads kernel modules.
