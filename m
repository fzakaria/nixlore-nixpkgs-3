From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Tue, 11 Dec 2018 22:13:22 +0000
Message-ID: <32050.rc240811480@nixpkgs.nixlore.dev>
In-Reply-To: <32050.rc240019551@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.rc240019551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r240811480
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/vdr.nix b/nixos/modules/services/hardware/vdr.nix
> @@ -0,0 +1,99 @@
> [...]
> +      if ! [ -d /var/cache/vdr ]; then
> +        mkdir -p /var/cache/vdr
> +        chown vdr:vdr /var/cache/vdr
> +      fi
> +
> +      if ! [ -d "${libDir}" ]; then
> +        mkdir -p "${libDir}"
> +        cp --dereference -r "${cfg.package}"/share/vdr/conf/* "${libDir}"

It is OK to remove that feature.
