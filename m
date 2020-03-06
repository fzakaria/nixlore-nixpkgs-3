From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-fan: init at 0.0.6
Date: Fri, 06 Mar 2020 14:37:12 +0000
Message-ID: <78474.rc388937867@nixpkgs.nixlore.dev>
In-Reply-To: <78474.patch.1c789b1c29bc@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev> <78474.patch.1c789b1c29bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474#discussion_r388937867
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu-fan.nix b/nixos/modules/services/hardware/amdgpu-fan.nix
> @@ -0,0 +1,73 @@
> [...]
> +            `ls /sys/class/drm | grep "^card[[:digit:]]$"`
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkg ];

Is this needed in `systemPackages`? If you don't need the binary or something else from the package this shouldn't be needed.
