From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql service: change default data directory for 17.09
Date: Fri, 19 May 2017 22:33:45 +0000
Message-ID: <25931.rc117587638@nixpkgs.nixlore.dev>
In-Reply-To: <25931.patch.f469bd83bb93@nixpkgs.nixlore.dev>
References: <25931@nixpkgs.nixlore.dev> <25931.patch.f469bd83bb93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25931#discussion_r117587638
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -166,6 +166,10 @@ in
>  
>    config = mkIf config.services.mysql.enable {
>  
> +    services.mysql.dataDir =
> +      mkDefault (if versionAtLeast config.system.stateVersion "17.09" then "/var/db/mysql"

👍
