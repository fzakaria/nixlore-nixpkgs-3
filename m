From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Thu, 02 May 2019 21:12:56 +0000
Message-ID: <60422.rc280598114@nixpkgs.nixlore.dev>
In-Reply-To: <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r280598114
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

This prevents you from setting package manually. I believe that if if `package` needs to be settable as an option there probably needs to be some kind of logic like

```nix
mkIf (cfg.enable) 
  (mkIf (cfg.overlays != [] || cfg.base != null) 
    { hardware.deviceTree.package = ...; })
```


I.e. With just `package` set I'm getting 

```
The unique option `hardware.deviceTree.package' is defined multiple times, in `...'  and `/nix/store/.../nixos/modules/hardware/device-tree.nix'
```
