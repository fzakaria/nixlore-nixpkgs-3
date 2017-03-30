From: "andrewthad" <andrewthad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make graphite do fewer recursive chowns when starting
Date: Thu, 30 Mar 2017 13:04:25 +0000
Message-ID: <24442.rc108919761@nixpkgs.nixlore.dev>
In-Reply-To: <24442.rc108878191@nixpkgs.nixlore.dev>
References: <24442@nixpkgs.nixlore.dev> <24442.rc108878191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24442#discussion_r108919761
X-GitHub-Login: andrewthad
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

I had no idea what `db-created` even is. It was previously being set to have graphite as its owner, so I left it that way. Looking over it again, it seems like just a part of the way that nixos manages graphite and is in no way touched by graphite itself. So, I'll go ahead and change that and move `touch` to be last.
