From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add extraArguments option for mysqld
Date: Wed, 29 Nov 2017 03:14:58 +0000
Message-ID: <31675.rc153685002@nixpkgs.nixlore.dev>
In-Reply-To: <31675.patch.96a85a82653e@nixpkgs.nixlore.dev>
References: <31675@nixpkgs.nixlore.dev> <31675.patch.96a85a82653e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31675#discussion_r153685002
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -267,7 +276,7 @@ in
>              chown -R ${cfg.user} /run/mysqld
>            '';
>  
> -        serviceConfig.ExecStart = "${mysql}/bin/mysqld --defaults-extra-file=${myCnf} ${mysqldOptions}";
> +        serviceConfig.ExecStart = "${mysql}/bin/mysqld --defaults-extra-file=${myCnf} ${mysqldOptions} ${concatStringsSep " " cfg.extraArguments}";

I think you should join the arguments using `lib.escapeShellArgs`.
