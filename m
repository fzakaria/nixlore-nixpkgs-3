From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Wed, 04 Sep 2019 13:49:18 +0000
Message-ID: <56255.rc320768960@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc320368643@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc320368643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r320768960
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

Why does the directory where you save them make any difference?

Let's keep the discussion about logs in the other comment/thread btw :)
