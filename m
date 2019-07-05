From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system.autoUpgrade: optionally allow rebooting the system on kernel change
Date: Fri, 05 Jul 2019 17:47:01 +0000
Message-ID: <64267.rc300759076@nixpkgs.nixlore.dev>
In-Reply-To: <64267.rc300284346@nixpkgs.nixlore.dev>
References: <64267@nixpkgs.nixlore.dev> <64267.rc300284346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64267#discussion_r300759076
X-GitHub-Login: tokudan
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

If someone figures out a use case where it doesn't work, we can change the module, I guess.
