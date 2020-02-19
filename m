From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Don't create /nix/var/nix/{gcroots,per-user}/per-user with 1777 permission
Date: Wed, 19 Feb 2020 18:49:24 +0000
Message-ID: <70874.rc381473845@nixpkgs.nixlore.dev>
In-Reply-To: <70874.patch.9d0de0dc57ce@nixpkgs.nixlore.dev>
References: <70874@nixpkgs.nixlore.dev> <70874.patch.9d0de0dc57ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70874#discussion_r381473845
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -446,7 +446,7 @@ in
>      system.activationScripts.nix = stringAfter [ "etc" "users" ]
>        ''
>          # Create directories in /nix.
> -        ${nix}/bin/nix ping-store
> +        ${nix}/bin/nix ping-store --no-net

This line doesn’t seem to create user-specific directories.
