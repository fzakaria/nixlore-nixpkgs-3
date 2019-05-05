From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Sun, 05 May 2019 21:18:18 +0000
Message-ID: <60422.rc281039176@nixpkgs.nixlore.dev>
In-Reply-To: <60422.rc280598114@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.rc280598114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r281039176
X-GitHub-Login: rehno-lindeque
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

> Is making internal = true; the correct way of making it not settable?

I'm not sure, possibly? Should it be exposed via `mkOption` at all? I imagined that it would have just been a simple let binding if it wasn't intended to be exposed as a settable option, but I could be wrong about that.

```nix
let 
  package = if (cfg.overlays != [])
       then pkgs.deviceTree.applyOverlays cfg.base cfg.overlays else cfg.base;
in
   ...
```
