From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 11:50:28 +0000
Message-ID: <23026.rc111369951@nixpkgs.nixlore.dev>
In-Reply-To: <23026.rc111301586@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.rc111301586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111369951
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-prepare-root.sh b/nixos/modules/installer/tools/nixos-prepare-root.sh
> @@ -0,0 +1,126 @@
> [...]
> +    fakechroot -- chroot $mountPoint nix-env --option build-use-substitutes false \
> +        "${extraBuildFlags[@]}" -p /nix/var/nix/profiles/per-user/root/channels --set "$channel" --quiet
> +fi
> +mkdir -m 0700 -p $mountPoint/root/.nix-defexpr
> +ln -sfn /nix/var/nix/profiles/per-user/root/channels $mountPoint/root/.nix-defexpr/channels
> +
> +# Grub needs an mtab.
> +ln -sfn /proc/mounts $mountPoint/etc/mtab

Yep!
