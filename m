From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Sun, 17 May 2020 20:44:40 +0000
Message-ID: <74283.rc426302979@nixpkgs.nixlore.dev>
In-Reply-To: <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r426302979
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
> @@ -0,0 +1,92 @@
> [...]
> +        DefaultDependencies="no";
> +        ConditionCapability="CAP_SYS_MODULE";
> +      };
> +
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = "yes";
> +        ExecStart = "${systemd}/lib/systemd/systemd-modules-load ${cfg.configDir}/%I.conf";

```suggestion
        ExecStart = "/run/current-system/sw/lib/systemd/systemd-modules-load ${cfg.configDir}/%I.conf";
```
