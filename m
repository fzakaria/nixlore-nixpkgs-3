From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tarsnap: add symlink options and a restore service
Date: Tue, 27 Mar 2018 00:31:51 +0000
Message-ID: <37897.rc177275285@nixpkgs.nixlore.dev>
In-Reply-To: <37897.patch.c515f7036ecd@nixpkgs.nixlore.dev>
References: <37897@nixpkgs.nixlore.dev> <37897.patch.c515f7036ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37897#discussion_r177275285
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
> @@ -329,7 +345,50 @@ in
> [...]
> -      }) gcfg.archives;
> +      }) gcfg.archives) //
> +
> +      (mapAttrs' (name: cfg: nameValuePair "tarsnap-restore-${name}"{
> +        description = "Tarsnap restore '${name}'";
> +        requires    = [ "network-online.target" ];
> +
> +        path = [ pkgs.iputils pkgs.tarsnap pkgs.utillinux ];

Nitpick: `path = with pkgs; [ iputils tarsnap utillinux ];`
