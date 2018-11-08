From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: fix mysql issue, add mysql socket auth, and add a nixos test
Date: Thu, 08 Nov 2018 11:20:27 +0000
Message-ID: <49814.rc231850813@nixpkgs.nixlore.dev>
In-Reply-To: <49814.rc231784480@nixpkgs.nixlore.dev>
References: <49814@nixpkgs.nixlore.dev> <49814.rc231784480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49814#discussion_r231850813
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -253,7 +261,7 @@ in
>  
>      systemd.services.gitea = {
>        description = "gitea";
> -      after = [ "network.target" "postgresql.service" ];
> +      after = [ "network.target" "postgresql.service" ] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";

Thanks for catching!
