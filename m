From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Fri, 16 Mar 2018 08:00:44 +0000
Message-ID: <36927.rc175018210@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175018210
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,510 @@
> [...]
> +    if ! borg list; then
> +      borg init \
> +        --encryption ${cfg.encryption.mode} \
> +        ${cfg.extraInitArgs}
> +      ${cfg.postInit}
> +    fi
> +  '' + ''
> +    borg create \

Doh. I just realized that to use this module, I need a way to add extra arguments to "borg create", that are only known at runtime. See https://github.com/borgbackup/borg/issues/3635#issuecomment-369044029.

Hm, an alternative would be to inspect the NixOS configuration to find and exclude autofs mountpoints. But ugh...
