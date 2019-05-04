From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Sat, 04 May 2019 13:55:52 +0000
Message-ID: <60422.rc280982659@nixpkgs.nixlore.dev>
In-Reply-To: <60422.rc280598114@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.rc280598114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r280982659
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -0,0 +1,56 @@
> [...]
> +          '';
> +        };
> +      };
> +  };
> +
> +  config = mkIf (cfg.enable) {
> +    hardware.deviceTree.package = if (cfg.overlays != [])
> +      then pkgs.deviceTree.applyOverlays cfg.base cfg.overlays else cfg.base;

I don't think `package` needs to bet settable - if `overlays` is empty, then `base` just becomes `package`. Is making `internal = true;` the correct way of making it not settable?
