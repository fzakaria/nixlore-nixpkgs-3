From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sat, 02 Mar 2019 12:39:30 +0000
Message-ID: <56255.rc261825527@nixpkgs.nixlore.dev>
In-Reply-To: <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r261825527
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -642,6 +641,11 @@ in
>        }
>      ];
>  
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.stateDir} 0750 ${cfg.user} ${cfg.group} - -"
> +      "d /run/nginx 0750 ${cfg.user} ${cfg.group} - -"

In the case of a hard code path like /run/nginx instead of tmpfiles.d you should probably use:
`serviceConfig.RuntimeDirectory = "nginx";
serviceConfig.RuntimeDirectoryMode = "0750";`
