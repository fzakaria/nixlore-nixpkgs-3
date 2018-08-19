From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undervolt: init at 0.2.8
Date: Sun, 19 Aug 2018 17:18:21 +0000
Message-ID: <44919.rc211109273@nixpkgs.nixlore.dev>
In-Reply-To: <44919.patch.4142020e459b@nixpkgs.nixlore.dev>
References: <44919@nixpkgs.nixlore.dev> <44919.patch.4142020e459b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44919#discussion_r211109273
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -0,0 +1,119 @@
> [...]
> +      description = "Intel Undervolting Service";
> +      serviceConfig = {
> +        Type = "oneshot";
> +        Restart = "no";
> +        ExecStart = ''
> +          ${pkgs.undervolt}/bin/undervolt -v \
> +            ${optionalString (cfg.coreOffset != null) "--core ${cfg.coreOffset}"} \
> +            ${optionalString (cfg.coreOffset != null) "--cache ${cfg.coreOffset}"} \

Is it wanted that `--cache` uses `cfg.coreOffset`?

Yes it is:

> Core or Cache offsets have no effect. It is not possible to set different offsets for CPU Core and Cache. The CPU will take the smaller of the two offsets, and apply that to both CPU and Cache. A warning message will be displayed if you attempt to set different offsets.

Please add a comment explaining so there's nobody trying to helpfully "fix" what's not to be fixed.
