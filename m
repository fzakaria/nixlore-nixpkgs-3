From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicity: init
Date: Tue, 08 Jan 2019 03:50:40 +0000
Message-ID: <53463.rc245870769@nixpkgs.nixlore.dev>
In-Reply-To: <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
References: <53463@nixpkgs.nixlore.dev> <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53463#discussion_r245870769
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -0,0 +1,99 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.duplicity = {
> +      description = "Backup files with duplicity.";
> +      script =

Note that since you didn't set a user, this runs as root. Try looking into systemd's `ReadOnlyPaths` and `InaccessiblePaths` to limit this to a user so we don't need root. Probably even `DynamicUser` could work, then we don't need any fixed user at all.
