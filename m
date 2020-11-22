From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Sun, 22 Nov 2020 15:29:11 +0000
Message-ID: <85550.rc528351232@nixpkgs.nixlore.dev>
In-Reply-To: <85550.patch.5b153dde62af@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.patch.5b153dde62af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r528351232
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forked-daapd.nix b/nixos/modules/services/misc/forked-daapd.nix
> @@ -0,0 +1,149 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.forked-daapd;
> +
> +  configPrimitives = with types; (nullOr (either (either (either bool int) str) path));

Don't we have something that roughly works like

```nix
nullOr (oneOf [bool int str path])
```

In the libs? This could be a "fold either".
