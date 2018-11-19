From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 23:56:15 +0000
Message-ID: <48423.rc234826126@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234826126
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -0,0 +1,93 @@
> [...]
> +    systemd.services = mapAttrs' (name: fs: nameValuePair "beesd@${name}" {
> +      description = "Block-level BTRFS deduplication for %i";
> +      after = [ "sysinit.target" ];
> +
> +      serviceConfig = {
> +        # Values from https://github.com/Zygo/bees/blob/v0.6.1/scripts/beesd%40.service.in
> +        ExecStart="${pkgs.bees}/bin/bees-service-wrapper run %i";
> +        ExecStopPost="${pkgs.bees}/bin/bees-service-wrapper cleanup %i";

Very minor nitpick: The `=` signs don't have any air to breath around them!
