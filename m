From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Tue, 11 Dec 2018 22:19:55 +0000
Message-ID: <32050.rc240813671@nixpkgs.nixlore.dev>
In-Reply-To: <32050.rc240019597@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.rc240019597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r240813671
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/vdr.nix b/nixos/modules/services/hardware/vdr.nix
> @@ -0,0 +1,99 @@
> [...]
> +      if ! [ -d "${cfg.videoDir}" ]; then
> +        mkdir -p "${cfg.videoDir}"
> +        chown vdr:vdr "${cfg.videoDir}"
> +      fi
> +    '';
> +
> +    security.sudo.configFile = ''
> +      vdr ALL=(root) NOPASSWD:${pkgs.utillinux}/bin/rtcwake

That's true. I think it was a bad design to expect that rtcwake is used during shutdown. Will be removed.
