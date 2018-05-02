From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] NixOS: Add networking.rini module
Date: Wed, 02 May 2018 07:39:56 +0000
Message-ID: <39691.rc185414159@nixpkgs.nixlore.dev>
In-Reply-To: <39691@nixpkgs.nixlore.dev>
References: <39691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39691#discussion_r185414159
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rina.nix b/nixos/modules/services/networking/rina.nix
> @@ -0,0 +1,185 @@
> [...]
> +      wants = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      # stopIfChanged = false;
> +
> +      path = [ cfg.package ];
> +      preStart = ''
> +        mkdir -p /var/log/irati
> +      '';

You can do ```serviceConfig.LogsDirectory = "irati";``` instead of manually creating the directory.
