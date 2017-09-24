From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysqlBackup service: Grant privileges to backup user
Date: Sun, 24 Sep 2017 15:07:56 +0000
Message-ID: <29703.rc140658818@nixpkgs.nixlore.dev>
In-Reply-To: <29703.rc140658714@nixpkgs.nixlore.dev>
References: <29703@nixpkgs.nixlore.dev> <29703.rc140658714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29703#discussion_r140658818
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -9,7 +9,7 @@ let
>    cfg = config.services.mysqlBackup ;
>    location = cfg.location ;
>    mysqlBackupCron = db : ''
> -    ${cfg.period} ${cfg.user} ${mysql}/bin/mysqldump ${if cfg.singleTransaction then "--single-transaction" else ""} ${db} | ${gzip}/bin/gzip -c > ${location}/${db}.gz
> +    ${cfg.period} ${cfg.user} ${mysql}/bin/mysqldump -u ${cfg.user} ${if cfg.singleTransaction then "--single-transaction" else ""} ${db} | ${gzip}/bin/gzip -c > ${location}/${db}.gz

Unix socket authentication, through the new `services.mysql.ensureUsers` option.
