From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs-replication.nix: expose port in config.
Date: Sat, 04 Apr 2020 01:14:52 +0000
Message-ID: <84226.rc403403357@nixpkgs.nixlore.dev>
In-Reply-To: <84226.patch.67f72e76ff5d@nixpkgs.nixlore.dev>
References: <84226@nixpkgs.nixlore.dev> <84226.patch.67f72e76ff5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84226#discussion_r403403357
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/zfs-replication.nix b/nixos/modules/services/backup/zfs-replication.nix
> @@ -73,7 +80,7 @@ in {
>          "https://github.com/alunduil/zfs-replicate"
>        ];
>        restartIfChanged = false;
> -      serviceConfig.ExecStart = "${pkgs.zfs-replicate}/bin/zfs-replicate${recursive} -l ${escapeShellArg cfg.username} -i ${escapeShellArg cfg.identityFilePath}${followDelete} ${escapeShellArg cfg.host} ${escapeShellArg cfg.remoteFilesystem} ${escapeShellArg cfg.localFilesystem}";
> +      serviceConfig.ExecStart = "${pkgs.zfs-replicate}/bin/zfs-replicate${recursive} -p ${escapeShellArg toString cfg.port} -l ${escapeShellArg cfg.username} -i ${escapeShellArg cfg.identityFilePath}${followDelete} ${escapeShellArg cfg.host} ${escapeShellArg cfg.remoteFilesystem} ${escapeShellArg cfg.localFilesystem}";

What will happen if the remote host is configured via ssh's config to be a specific port, will the `-p` here override that, possibly breaking those users?
