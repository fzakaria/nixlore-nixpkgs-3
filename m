From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Wed, 04 Sep 2019 07:57:20 +0000
Message-ID: <56255.rc320621099@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc320368643@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc320368643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r320621099
X-GitHub-Login: Izorkin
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

/var/spool/nginx directory is not only used to keep logs, but also hashed data and temporary files. On highly loaded systems amount of hashed data may be big. Therefore, placing of them in /var/log/nginx directory is incorrect.
