From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Youtrack package and service
Date: Mon, 16 Apr 2018 14:20:15 +0000
Message-ID: <39008.rc181750489@nixpkgs.nixlore.dev>
In-Reply-To: <39008.patch.000482ffc470@nixpkgs.nixlore.dev>
References: <39008@nixpkgs.nixlore.dev> <39008.patch.000482ffc470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39008#discussion_r181750489
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/youtrack.nix b/nixos/modules/services/web-apps/youtrack.nix
> @@ -0,0 +1,160 @@
> [...]
> +      home = cfg.statePath;
> +      createHome = true;
> +      group = "youtrack";
> +    };
> +
> +    users.groups.youtrack = {};
> +
> +    services.nginx = mkIf (cfg.virtualHost != null) {

`nginx` doesn't seem to be necessary for YouTrack to run, so this should probably be up to user to set up.
