From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Sat, 09 Feb 2019 20:31:12 +0000
Message-ID: <55413.rc255312447@nixpkgs.nixlore.dev>
In-Reply-To: <55413@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r255312447
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwaren_rs/default.nix b/nixos/modules/services/security/bitwaren_rs/default.nix
> @@ -0,0 +1,462 @@
> [...]
> +        BACKUP_FOLDER = cfg.backupFolder;
> +      };
> +      path = with pkgs; [ sqlite ];
> +      serviceConfig = {
> +        SyslogIdentifier = "backup-bitwarden_rs";
> +        User = cfg.backupUser;
> +        Group = cfg.backupGroup;
> +        ExecStart = "${pkgs.bash}/bin/bash ${./backup.sh}";

this service needs also to be a dynamic user when the main one is, otherwise it won't have access to /var/lib/bitwarden_rs
