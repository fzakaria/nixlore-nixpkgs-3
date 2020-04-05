From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sun, 05 Apr 2020 09:11:54 +0000
Message-ID: <84324.rc403672649@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r403672649
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,165 @@
> [...]
> +          "${optionalString (cfg.netName != null) "-n ${cfg.netName}"}"
> +          "${optionalString (cfg.cacheLimit != null) "--cache-limit ${toString cfg.cacheLimit}"}"
> +          "${optionalString (cfg.maxProcesses != null) "-m ${toString cfg.maxProcesses}"}"
> +          "${optionalString (cfg.hostname != null) "-N ${cfg.hostname}"}"
> +          "${optionalString cfg.noRemote "--no-remote"}"
> +          "${optionalString (cfg.nice != null) "--nice ${toString cfg.nice}"}"
> +          "${optionalString (cfg.schedulerHost != null) "-s ${cfg.schedulerHost}"}"
> +          "${cfg.extraConfig}"

```suggestion
          cfg.extraConfig
```
The same type of simplification applies above.
