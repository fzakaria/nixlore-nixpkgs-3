From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Mon, 11 Mar 2019 16:37:22 +0000
Message-ID: <56255.rc264321391@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc264320332@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc264320332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r264321391
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -642,22 +637,32 @@ in
>        }
>      ];
>  
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
> +      "d '${cfg.stateDir}/logs' 0750 ${cfg.user} ${cfg.group} - -"

Yes, tested in VirtualPC.
