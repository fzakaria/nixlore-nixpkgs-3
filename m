From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add extraFlags option
Date: Sun, 25 Feb 2018 19:42:21 +0000
Message-ID: <35541.rc170464349@nixpkgs.nixlore.dev>
In-Reply-To: <35541.rc170463163@nixpkgs.nixlore.dev>
References: <35541@nixpkgs.nixlore.dev> <35541.rc170463163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35541#discussion_r170464349
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -714,7 +724,10 @@ in
>              ${optionalString cfg.autoStart ''
>                AUTO_START=1
>              ''}
> -            EXTRA_NSPAWN_FLAGS="${mkBindFlags cfg.bindMounts}"
> +            EXTRA_NSPAWN_FLAGS="${(mkBindFlags cfg.bindMounts) +
> +              (if cfg.extraFlags != null && cfg.extraFlags != []
> +               then '' ${" " + concatStringsSep " " cfg.extraFlags}''

@danbst  thank you for your suggestions to clean up the code
