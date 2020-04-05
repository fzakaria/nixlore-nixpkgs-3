From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sun, 05 Apr 2020 09:14:01 +0000
Message-ID: <84324.rc403672872@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r403672872
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/scheduler.nix b/nixos/modules/services/networking/icecream/scheduler.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart = concatStringsSep " " [
> +          "${getBin cfg.package}/bin/icecc-scheduler"
> +          "-p ${toString cfg.port}"
> +          "${optionalString (cfg.netName != null) "-n ${toString cfg.netName}"}"
> +          "${optionalString cfg.persistentClientConnection "-r"}"
> +          "${cfg.extraConfig}"

```suggestion
          cfg.extraConfig
```
same above
