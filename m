From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Mon, 04 Mar 2019 17:34:42 +0000
Message-ID: <56255.rc262165502@nixpkgs.nixlore.dev>
In-Reply-To: <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r262165502
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -642,6 +642,10 @@ in
>        }
>      ];
>  
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.stateDir} 0750 ${cfg.user} ${cfg.group} - -"

You should quote stateDir:
`"d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"`
