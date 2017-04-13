From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 19:39:41 +0000
Message-ID: <23026.rc111470492@nixpkgs.nixlore.dev>
In-Reply-To: <23026.rc111300747@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.rc111300747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111470492
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -130,120 +98,58 @@ if [ ! -e "$mountPoint/$NIXOS_CONFIG" ] && [ -z "$closure" ]; then
> [...]
> -ln -sf @shell@ $mountPoint/bin/sh
> +# TODO: do I need to set NIX_SUBSTITUTERS here or is the --option binary-caches above enough?
> 
> -# Build hooks likely won't function correctly in the minimal chroot; just disable them.
> -unset NIX_BUILD_HOOK
> +# A place to drop temporary closures
> +tmpdir="$(mktemp -d)"
> +trap "rm -rf $tmpdir" EXIT

Dammit you thwarted my evil attempts to subvert everything. Fine, I'll add quotes there too!
