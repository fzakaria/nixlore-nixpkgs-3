From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Wed, 14 Mar 2018 11:44:31 +0000
Message-ID: <36927.rc174431709@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc174283733@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc174283733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r174431709
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,433 @@
> [...]
> +    concatStringsSep " "
> +      (mapAttrsToList (x: y: "--keep-${x}=${toString y}") cfg.prune.keep);
> +
> +  mkBackupScript = cfg: ''
> +    ${cfg.preHook}
> +    borg init \
> +      --encryption ${cfg.encryption.mode} \
> +      || true

The reason is that user might thing their backup works, while they backup the whole time on the same filesystem where the data is located.
