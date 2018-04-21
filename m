From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: init
Date: Sat, 21 Apr 2018 07:47:07 +0000
Message-ID: <38948.rc183203219@nixpkgs.nixlore.dev>
In-Reply-To: <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
References: <38948@nixpkgs.nixlore.dev> <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38948#discussion_r183203219
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -0,0 +1,133 @@
> [...]
> +        repository = mkOption {
> +          type = types.str;
> +          description = ''
> +            repository to backup to.
> +          '';
> +          example = "sftp:backup@192.168.1.100:/backups/${name}";
> +        };
> +        directories = mkOption {

Can't you backup single files? I think a name like `paths` would be more appropriate.
