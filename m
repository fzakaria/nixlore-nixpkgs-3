From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Some light mysql service enhancements
Date: Tue, 04 Oct 2016 09:49:07 +0000
Message-ID: <19210.rc81721610@nixpkgs.nixlore.dev>
In-Reply-To: <19210.rc81664751@nixpkgs.nixlore.dev>
References: <19210@nixpkgs.nixlore.dev> <19210.rc81664751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19210#discussion_r81721610
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -180,12 +194,14 @@ in
> [...]
> -                chown -R ${cfg.user} ${cfg.dataDir}
> +                mkdir -p ${cfg.dataDir}
>                  ${mysql}/bin/mysql_install_db ${mysqldOptions}
>                  touch /tmp/mysql_init
>              fi
>  
> +            chmod -m 700 ${cfg.dataDir}
> +            chown -R ${cfg.user} ${cfg.dataDir}

It's possible to ask chmod/chown to only update permissions if they differ, is that better?
