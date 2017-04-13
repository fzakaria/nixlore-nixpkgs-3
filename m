From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 02:40:41 +0000
Message-ID: <23026.rc111301317@nixpkgs.nixlore.dev>
In-Reply-To: <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev> <23026.patch.d990aa716327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#discussion_r111301317
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-prepare-root.sh b/nixos/modules/installer/tools/nixos-prepare-root.sh
> @@ -0,0 +1,126 @@
> [...]
> +        fakechroot -- chroot $mountPoint nix-store --register-validity < $i
> +    fi
> +done
> +
> +# Create the required /bin/sh symlink; otherwise lots of things
> +# (notably the system() function) won't work.
> +mkdir -m 0755 -p $mountPoint/bin
> +# !!! assuming that @shell@ is in the closure

Why not just add a `shell.closure`?
