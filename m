From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin: init at 1.21.0, tangled-spindle: init at 1.20.2, nixos/tangled-knot, nixos/tangled-bobbin, nixos/tangled-spindle: init module
Date: Tue, 22 Dec 2026 14:03:46 +0000
Message-ID: <605737.rc5018313293@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.eff508f92cff@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.eff508f92cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5018313293
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140346.3MTSz_JSdgaE6S_suA5VggVXtbnWv4FhDirE7xk7K_o@z>

> diff --git a/nixos/modules/services/misc/tangled-spindle.nix b/nixos/modules/services/misc/tangled-spindle.nix
> @@ -0,0 +1,303 @@
> [...]
> +    )}
> +    ${lib.optionalString (cfg.environmentFile != null) ''
> +      set -a
> +      source ${lib.escapeShellArg cfg.environmentFile}
> +      set +a
> +    ''}
> +    if [ "$(id -u)" = 0 ]; then
> +      exec ${pkgs.util-linux}/bin/runuser -u ${lib.escapeShellArg cfg.user} -- ${lib.getExe cfg.package} "$@"

```suggestion
      exec ${lib.getExe' pkgs.util-linux "runuser"} -u ${lib.escapeShellArg cfg.user} -- ${lib.getExe cfg.package} "$@"
```
