From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system.autoUpgrade: optionally allow rebooting the system on kernel change
Date: Thu, 04 Jul 2019 08:24:41 +0000
Message-ID: <64267.rc300284346@nixpkgs.nixlore.dev>
In-Reply-To: <64267.patch.4b5c00fff931@nixpkgs.nixlore.dev>
References: <64267@nixpkgs.nixlore.dev> <64267.patch.4b5c00fff931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64267#discussion_r300284346
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -78,11 +88,27 @@ let cfg = config.system.autoUpgrade; in
> [...]
> +        ${lib.optionalString cfg.allowReboot ''
> +          set -euo pipefail
> +          T=$(mktemp -d)
> +          cd "$T"
> +          ${config.system.build.nixos-rebuild}/bin/nixos-rebuild build ${toString cfg.flags}
> +          booted="$(readlink /run/booted-system/{initrd,kernel,kernel-modules})"
> +          built="$(readlink result/{initrd,kernel,kernel-modules})"
> +          cd /tmp

No need to build=>boot or switch. Just do boot=>reboot or switch

https://github.com/NixOS/nixpkgs/blob/6a63021eba70b8c96b65a42b0547c8ca11d200fb/nixos/modules/installer/tools/nixos-rebuild.sh#L354-L356

```
${nixos-rebuild} boot ${toString cfg.flags}
booted="$(readlink /run/booted-system/{initrd,kernel,kernel-modules})"
built="$(readlink /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
if [ "$booted" = "$built" ]; then
  ${nixos-rebuild} switch ${toString cfg.flags}
else
  /run/current-system/sw/bin/shutdown -r +1  
fi
```
Hardcoding `/nix/var/nix/profiles/system` path isn't nice, but 95% of usecases are covered. I think.
