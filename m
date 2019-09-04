From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Wed, 04 Sep 2019 13:49:30 +0000
Message-ID: <56255.rc320769061@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc320370720@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc320370720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r320769061
X-GitHub-Login: asymmetric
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

Note that `/var/log/nginx/` is the directory used in this [official nginx config example](https://nginx.org/en/docs/example.html). Why do we need to divert from it?
