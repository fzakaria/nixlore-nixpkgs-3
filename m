From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Sat, 08 Dec 2018 23:34:38 +0000
Message-ID: <32050.rc240019597@nixpkgs.nixlore.dev>
In-Reply-To: <32050.patch.75bceb378fa3@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.patch.75bceb378fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r240019597
X-GitHub-Login: Mic92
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

This one also needs sudo to be activated I think.
