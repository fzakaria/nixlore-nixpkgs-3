From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Fri, 14 Apr 2017 23:53:51 +0000
Message-ID: <23026.rc111651267@nixpkgs.nixlore.dev>
In-Reply-To: <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111651267
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -130,121 +98,57 @@ if [ ! -e "$mountPoint/$NIXOS_CONFIG" ] && [ -z "$closure" ]; then
> [...]
> -
> -
> -# Create the required /bin/sh symlink; otherwise lots of things
> -# (notably the system() function) won't work.
> -mkdir -m 0755 -p $mountPoint/bin
> -# !!! assuming that @shell@ is in the closure
> -ln -sf @shell@ $mountPoint/bin/sh
> +# TODO: do I need to set NIX_SUBSTITUTERS here or is the --option binary-caches above enough?

Does anyone know what this does and whether it's necessary? My understanding is that we only used it before to handle the `copy-from-other-stores.pl` substituter, but I'm not really sure.
