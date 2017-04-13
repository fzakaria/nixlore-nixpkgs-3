From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 02:43:03 +0000
Message-ID: <23026.rc111301514@nixpkgs.nixlore.dev>
In-Reply-To: <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111301514
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-prepare-root.sh b/nixos/modules/installer/tools/nixos-prepare-root.sh
> @@ -0,0 +1,126 @@
> [...]
> +mkdir -m 0755 -p $mountPoint/nix/var/nix/profiles
> +mkdir -m 1777 -p $mountPoint/nix/var/nix/profiles/per-user
> +mkdir -m 0755 -p $mountPoint/nix/var/nix/profiles/per-user/root
> +# srcs=$(nix-env "${extraBuildFlags[@]}" -p /nix/var/nix/profiles/per-user/root/channels -q nixos --no-name --out-path 2>/dev/null || echo -n "")
> +if [ -z "$noChannelCopy" ] && [ -n "$channel" ]; then
> +    echo "copying channel..."
> +    fakechroot -- chroot $mountPoint nix-env --option build-use-substitutes false \
> +        "${extraBuildFlags[@]}" -p /nix/var/nix/profiles/per-user/root/channels --set "$channel" --quiet

This will entail actual building, right? Or is there a `channel.closure` I missed?
