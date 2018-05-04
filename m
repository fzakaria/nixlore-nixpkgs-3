From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server module: init
Date: Fri, 04 May 2018 12:41:04 +0000
Message-ID: <39943.rc186069338@nixpkgs.nixlore.dev>
In-Reply-To: <39943.rc185998670@nixpkgs.nixlore.dev>
References: <39943@nixpkgs.nixlore.dev> <39943.rc185998670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39943#discussion_r186069338
X-GitHub-Login: bachp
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

No I haven't. This is just a minimal service atm. But I will take a look at the borg backup service and see if I can add some hardening here.
