From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add extraFlags option
Date: Sun, 25 Feb 2018 19:06:46 +0000
Message-ID: <35541.rc170463163@nixpkgs.nixlore.dev>
In-Reply-To: <35541.patch.a82aae30846c@nixpkgs.nixlore.dev>
References: <35541@nixpkgs.nixlore.dev> <35541.patch.a82aae30846c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35541#discussion_r170463163
X-GitHub-Login: danbst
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

Also, little nitpicks:
- you can use lib.optionalString instead of if-then-else
- you add one space before antiquotation, and one inside. One of them seems to be redundant
