From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs-replication.nix: expose port in config.
Date: Sat, 04 Apr 2020 01:20:37 +0000
Message-ID: <84226.rc403404118@nixpkgs.nixlore.dev>
In-Reply-To: <84226.rc403403357@nixpkgs.nixlore.dev>
References: <84226@nixpkgs.nixlore.dev> <84226.rc403403357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84226#discussion_r403404118
X-GitHub-Login: alunduil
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

@grahamc I'm not sure I completely follow.  Are you asking if the /root/.ssh/config includes a Port directive for this host will that be overridden in this execution?  The answer is yes and it currently is since zfs-replicate defaults the port argument to 22.

Let me know if I'm misunderstanding the question though.
