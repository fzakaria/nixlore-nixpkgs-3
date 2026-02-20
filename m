From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Fri, 20 Feb 2026 00:20:05 +0000
Message-ID: <473285.rc2830769710@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r2830769710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260220002005.dqOLxeWgLO0Z9QGawvYmNW6THn67aeH-nQJlnMxPOXs@z>

> diff --git a/nixos/modules/services/web-apps/jelu.nix b/nixos/modules/services/web-apps/jelu.nix
> @@ -0,0 +1,254 @@
> [...]
> +        XDG_CACHE_HOME = "${cfg.dataDir}/.cache";
> +      };
> +
> +      preStart = ''
> +        mkdir -p "${cfg.settings.jelu.database.path}"
> +        mkdir -p "${cfg.settings.jelu.files.images}"
> +        mkdir -p "${cfg.settings.jelu.files.imports}"
> +      '';

Please use tmpfiles to create directories
