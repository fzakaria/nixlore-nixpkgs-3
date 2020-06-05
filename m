From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Fri, 05 Jun 2020 11:48:16 +0000
Message-ID: <87833.rc435868302@nixpkgs.nixlore.dev>
In-Reply-To: <87833.rc435847939@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.rc435847939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r435868302
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -404,7 +401,7 @@ in
>                    done
>                  ''}
>  
> -                if [ -f /tmp/mysql_init ]
> +                if [ -f ${cfg.dataDir}/mysql_init ]

This doesn't make sense to me. The `mysql_init` file is created in the `ExecStartPre` script and then removed in the `ExecStartPost` script. Is the `systemd` managed `/tmp` directory changed between `ExecStartPre` and `ExecStartPost`?
