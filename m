From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Mon, 11 Mar 2019 02:49:02 +0000
Message-ID: <55422.rc264078896@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc262231964@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc262231964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r264078896
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,114 @@
> [...]
> +      };
> +
> +      environment = {
> +        LD_LIBRARY_PATH = "${config.boot.kernelPackages.nvidia_x11}/lib";
> +      };
> +
> +      script = ''
> +        ${pkgs.ethminer}/bin/.ethminer-wrapped \

Don't we want to have systemd call the unwrapped program directly? (which requires `environment.LD_LIBRARY_PATH="${config.boot.kernelPackages.nvidia_x11}/lib"` in systemd service config)?
