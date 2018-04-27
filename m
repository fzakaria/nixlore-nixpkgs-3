From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Youtrack package and service
Date: Fri, 27 Apr 2018 15:20:51 +0000
Message-ID: <39008.rc184720533@nixpkgs.nixlore.dev>
In-Reply-To: <39008.rc181750489@nixpkgs.nixlore.dev>
References: <39008@nixpkgs.nixlore.dev> <39008.rc181750489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39008#discussion_r184720533
X-GitHub-Login: yorickvP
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

It is made optional.
