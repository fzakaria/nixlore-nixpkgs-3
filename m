From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: fix mysql issue, add mysql socket auth, and add a nixos test
Date: Thu, 08 Nov 2018 07:23:53 +0000
Message-ID: <49814.rc231784480@nixpkgs.nixlore.dev>
In-Reply-To: <49814.patch.3ed52c78047b@nixpkgs.nixlore.dev>
References: <49814@nixpkgs.nixlore.dev> <49814.patch.3ed52c78047b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49814#discussion_r231784480
X-GitHub-Login: etu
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

I think you may want to remove postgres from the base list here
