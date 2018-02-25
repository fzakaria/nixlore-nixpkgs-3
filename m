From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add extraFlags option
Date: Sun, 25 Feb 2018 19:54:07 +0000
Message-ID: <35541.rc170464820@nixpkgs.nixlore.dev>
In-Reply-To: <35541.patch.a82aae30846c@nixpkgs.nixlore.dev>
References: <35541@nixpkgs.nixlore.dev> <35541.patch.a82aae30846c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35541#discussion_r170464820
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -724,10 +724,9 @@ in
> [...]
>              ''}
> -            EXTRA_NSPAWN_FLAGS="${(mkBindFlags cfg.bindMounts) +
> -              (if cfg.extraFlags != null && cfg.extraFlags != []
> -               then '' ${" " + concatStringsSep " " cfg.extraFlags}''
> -               else "")}"
> +            EXTRA_NSPAWN_FLAGS="${mkBindFlags cfg.bindMounts +
> +              optionalString (cfg.extraFlags != [])
> +                ''${" " + concatStringsSep " " cfg.extraFlags}''}"

Look like `''${...}''` can now be replaced by `( ... )` ;)
