From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make graphite do fewer recursive chowns when starting
Date: Thu, 30 Mar 2017 09:20:15 +0000
Message-ID: <24442.rc108878191@nixpkgs.nixlore.dev>
In-Reply-To: <24442.patch.8451edbe8601@nixpkgs.nixlore.dev>
References: <24442@nixpkgs.nixlore.dev> <24442.patch.8451edbe8601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24442#discussion_r108878191
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
> @@ -489,7 +490,10 @@ in {
>  
>              touch ${dataDir}/db-created
>  
> -            chown -R graphite:graphite ${cfg.dataDir}
> +            chown graphite:graphite ${cfg.dataDir}
> +            chown graphite:graphite ${cfg.dataDir}/db-created
> +            chown graphite:graphite ${cfg.dataDir}/whisper
> +            chown -R graphite:graphite ${cfg.dataDir}/log

Does `db-created` really needs to be owned by graphite? I would also make the touch command the last command in case commands before that fail.
