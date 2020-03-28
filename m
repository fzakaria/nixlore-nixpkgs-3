From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Sat, 28 Mar 2020 11:36:00 +0000
Message-ID: <83406.rc399652177@nixpkgs.nixlore.dev>
In-Reply-To: <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r399652177
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,134 @@
> [...]
> +        AmbientCapabilities = "cap_net_bind_service";
> +        ExecStart = 
> +          let
> +            argString = 
> +              if cfg.mode == "boot"
> +              then [ "boot" cfg.kernel ]
> +                   ++ optional (cfg.initrd != "") [ cfg.initrd ]
> +                   ++ optional (cfg.cmdLine != "") [ "--cmdline=${lib.escapeShellArg cfg.cmdLine}" ]

```suggestion
                   ++ optional (cfg.initrd != "") cfg.initrd
                   ++ optional (cfg.cmdLine != "") "--cmdline=${lib.escapeShellArg cfg.cmdLine}"
```
