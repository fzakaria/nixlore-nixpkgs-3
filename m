From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Sun, 16 Apr 2017 15:29:56 +0000
Message-ID: <23026.rc111686164@nixpkgs.nixlore.dev>
In-Reply-To: <23026.rc111651345@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.rc111651345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111686164
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-prepare-root.sh b/nixos/modules/installer/tools/nixos-prepare-root.sh
> @@ -0,0 +1,108 @@
> [...]
> +    $mountPoint/nix/var/nix/profiles \
> +    $mountPoint/nix/var/nix/db \
> +    $mountPoint/nix/var/log/nix/drvs
> +
> +mkdir -m 1775 -p $mountPoint/nix/store
> +
> +# TODO: move this back
> +# chown @root_uid@:@nixbld_gid@ $mountPoint/nix/store

I am not sure that all the bind mounts will give the desired effect even with sandboxing enabled, mind you. If you don't assume sandboxing, then `nixos-prepare-root.sh` should create a non-broken Nix situation that includes performing `chown`, so moving `chown` back from the specific installation script makes a lot of sense…
