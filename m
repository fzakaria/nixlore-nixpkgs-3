From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 10:10:56 +0000
Message-ID: <83406.rc398454429@nixpkgs.nixlore.dev>
In-Reply-To: <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r398454429
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,120 @@
> [...]
> +      serviceConfig = {
> +        User = "pixiecore";
> +        Restart = "always";
> +        AmbientCapabilities = "cap_net_bind_service";
> +        ExecStart = 
> +          let
> +            argString = if cfg.mode == "boot" then "boot ${cfg.kernel} ${cfg.initrd} --cmdline='${cfg.cmdLine}'"
> +            else "api ${cfg.apiServer}";

```suggestion
            argString = 
              if cfg.mode == "boot"
              then [ "boot" cfg.kernel cfg.initrd "--cmdline=${lib.escapeArgString cfg.cmdLine}" ]
              else [ "api" cfg.apiServer ];
```

and then use `lib.escapeShellArgs` below
