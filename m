From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Mon, 20 Feb 2017 22:04:07 +0000
Message-ID: <17106.rc102099360@nixpkgs.nixlore.dev>
In-Reply-To: <17106@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r102099360
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,146 @@
> [...]
> +    mkdir -p $out/server
> +    echo ${cfg.cellName} > $out/server/ThisCell
> +    cp ${cellServDB} $out/server/CellServDB
> +    cp ${cfg.bosConfig} $out/BosConfig
> +    printf "${concatStringsSep "\n" cfg.adminUsers }" >$out/server/UserList
> +    chmod 600 $out/server/UserList
> +  '';
> +  cellServDB = pkgs.runCommand "CellServDB" { } ''

Seems like this could be simplified by using `writeText`
