From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server module: init
Date: Fri, 04 May 2018 06:31:19 +0000
Message-ID: <39943.rc185998670@nixpkgs.nixlore.dev>
In-Reply-To: <39943.patch.7f53ee8412b6@nixpkgs.nixlore.dev>
References: <39943@nixpkgs.nixlore.dev> <39943.patch.7f53ee8412b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39943#discussion_r185998670
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
> @@ -0,0 +1,96 @@
> [...]
> +          ${optionalString cfg.appendOnly "--append-only"} \
> +          ${optionalString cfg.privateRepos "--private-repos"} \
> +          ${optionalString cfg.prometheus "--prometheus"} \
> +          ${concatStringsSep " " cfg.extraFlags} \
> +        '';
> +        Type = "simple";
> +        User = "restic";
> +        Group = "restic";

Did you think about using some of the hardening options like `ProtectSystem = "strict"` and `ReadWritePaths`?
You can also hava a look at the BorgBackup module.
