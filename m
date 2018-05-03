From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server module: init
Date: Thu, 03 May 2018 20:34:23 +0000
Message-ID: <39943.rc185928212@nixpkgs.nixlore.dev>
In-Reply-To: <39943.patch.7f53ee8412b6@nixpkgs.nixlore.dev>
References: <39943@nixpkgs.nixlore.dev> <39943.patch.7f53ee8412b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39943#discussion_r185928212
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
> @@ -0,0 +1,99 @@
> [...]
> +    systemd.services.restic-rest-server = {
> +      description = "Restic REST Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        # Make sure directories exist with correct owner
> +        mkdir -p ${cfg.dataDir}
> +        chown restic:restic ${cfg.dataDir}

This can better be done using `users.users.restic.createHome`.
