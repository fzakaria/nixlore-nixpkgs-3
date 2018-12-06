From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 15:44:16 +0000
Message-ID: <51566.rc239502030@nixpkgs.nixlore.dev>
In-Reply-To: <51566.patch.c6de45c0d798@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.patch.c6de45c0d798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239502030
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/google_oslogin.nix b/nixos/modules/security/google_oslogin.nix
> @@ -0,0 +1,63 @@
> [...]
> +      "d /run/google-sudoers.d 660 root root -"
> +    ];
> +
> +    # enable the nss module, so user lookups etc. work
> +    system.nssModules = [ package ];
> +
> +    # Ugly: sshd refuses to start if a store path is given because /nix/store is group-writable.
> +    # So indirect by a symlink.

This hack is borrowed from `nixos/modules/services/misc/sssd.nix`.
