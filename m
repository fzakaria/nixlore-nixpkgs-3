From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Tue, 03 Sep 2019 16:50:38 +0000
Message-ID: <56255.rc320374580@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc320370720@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc320370720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r320374580
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -632,22 +627,35 @@ in
>        }
>      ];
>  
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
> +      "d '${cfg.stateDir}/logs' 0750 ${cfg.user} ${cfg.group} - -"

Unfortunately not:
> The specified directory names must be relative, and may not include "..".
