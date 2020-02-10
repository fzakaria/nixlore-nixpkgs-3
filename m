From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Mon, 10 Feb 2020 14:42:20 +0000
Message-ID: <68897.rc377103468@nixpkgs.nixlore.dev>
In-Reply-To: <68897.rc375977036@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.rc375977036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r377103468
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -225,16 +245,47 @@ if [ -z "$_NIXOS_REBUILD_REEXEC" ]; then
> [...]
> +# actual flake.
> +if [[ -z $flake && -e /etc/nixos/flake.nix ]]; then
> +    flake="$(dirname "$(readlink -f /etc/nixos/flake.nix)")"
> +fi
> +
>  # Re-execute nixos-rebuild from the Nixpkgs tree.
> -if [ -z "$_NIXOS_REBUILD_REEXEC" -a -n "$canRun" -a -z "$fast" ]; then
> +# FIXME: get nixos-rebuild from $flake.

The re-exec is fundamentally broken anyway, since it tries to build `nixos-rebuild` with the old Nix. (The code to upgrade Nix happens later.) We could do `nix build $flake#nixosConfigurations.$flakeAttr.config.system.build.nixos-rebuild` but I don't think it's useful currently.
