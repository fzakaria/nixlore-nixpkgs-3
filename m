From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: init
Date: Sat, 14 Apr 2018 20:50:21 +0000
Message-ID: <38948.rc181563382@nixpkgs.nixlore.dev>
In-Reply-To: <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
References: <38948@nixpkgs.nixlore.dev> <38948.patch.59c498d91e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38948#discussion_r181563382
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -0,0 +1,119 @@
> [...]
> +            read the repository password from a file.
> +          '';
> +          example = "/etc/nixos/restic-password";
> +
> +        };
> +        repo = mkOption {
> +          type = types.str;
> +          default = "sftp:backup@prism.r:/backups/${config.name}";

Not all nixos users are connect to `retiolum` yet. Also the machine would run out of storage.
