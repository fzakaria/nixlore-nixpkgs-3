From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: Fix builduser count to work when maxJobs is auto
Date: Thu, 01 Aug 2019 06:45:33 +0000
Message-ID: <65709.rc309544166@nixpkgs.nixlore.dev>
In-Reply-To: <65709.patch.d7aa6df31f19@nixpkgs.nixlore.dev>
References: <65709@nixpkgs.nixlore.dev> <65709.patch.d7aa6df31f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65709#discussion_r309544166
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -467,7 +467,7 @@ in
>          fi
>        '';
>  
> -    nix.nrBuildUsers = mkDefault (lib.max 32 cfg.maxJobs);
> +    nix.nrBuildUsers = mkDefault (lib.max 32 (if cfg.maxJobs == "auto" then 0 else cfg.maxJobs));

This option becomes interesting once you have more then 32 hyper threads/cores :)
