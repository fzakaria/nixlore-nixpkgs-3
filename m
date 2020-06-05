From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Fri, 05 Jun 2020 11:00:46 +0000
Message-ID: <87833.rc435847939@nixpkgs.nixlore.dev>
In-Reply-To: <87833.patch.eed170d9ab64@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.patch.eed170d9ab64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r435847939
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

With `PrivateTmp` is this needed? I would just leave it as `/tmp`.

See comment below about `ReadWritePaths`.
