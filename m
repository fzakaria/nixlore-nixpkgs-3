From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardware: add enableRedistributalFirmware
Date: Tue, 09 May 2017 06:29:51 +0000
Message-ID: <25636.rc115415729@nixpkgs.nixlore.dev>
In-Reply-To: <25636.patch.05aa80c06ab4@nixpkgs.nixlore.dev>
References: <25636@nixpkgs.nixlore.dev> <25636.patch.05aa80c06ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25636#discussion_r115415729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -21,15 +31,27 @@ with lib;
> [...]
> +      ];
> +    })
> +    (mkIf cfg.enableAllFirmware {
> +      assertions = [{
> +        assertion = !cfg.enableAllFirmware || (config.nixpkgs.config.allowUnfree or false);
> +        message = ''
> +          the list of hardware.enableAllFirmware contains non-redistributable licensed firmware files.
> +            This requires nixpkgs.config.allowUnfree to be true.

This indentation is intentional for nice multi-line bullet points.
