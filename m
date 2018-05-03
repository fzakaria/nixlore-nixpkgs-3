From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server module: init
Date: Thu, 03 May 2018 20:54:07 +0000
Message-ID: <39943.rc185933257@nixpkgs.nixlore.dev>
In-Reply-To: <39943.rc185928212@nixpkgs.nixlore.dev>
References: <39943@nixpkgs.nixlore.dev> <39943.rc185928212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39943#discussion_r185933257
X-GitHub-Login: bachp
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

Good idea thanks. I will update the PR.
