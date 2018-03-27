From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tarsnap: add symlink options and a restore service
Date: Tue, 27 Mar 2018 00:37:47 +0000
Message-ID: <37897.rc177276093@nixpkgs.nixlore.dev>
In-Reply-To: <37897.patch.c515f7036ecd@nixpkgs.nixlore.dev>
References: <37897@nixpkgs.nixlore.dev> <37897.patch.c515f7036ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37897#discussion_r177276093
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
> @@ -329,7 +345,50 @@ in
> [...]
> +        description = "Tarsnap restore '${name}'";
> +        requires    = [ "network-online.target" ];
> +
> +        path = [ pkgs.iputils pkgs.tarsnap pkgs.utillinux ];
> +
> +        ##
> +        preStart = ''
> +          while ! ping -q -c 1 v1-0-0-server.tarsnap.com &> /dev/null; do sleep 3; done

Nitpick: should probably be split to multiple lines to fit 80 chars.
