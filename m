From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: init
Date: Wed, 08 Apr 2020 12:21:27 +0000
Message-ID: <84578.rc405481843@nixpkgs.nixlore.dev>
In-Reply-To: <84578.patch.5844ea85c3ad@nixpkgs.nixlore.dev>
References: <84578@nixpkgs.nixlore.dev> <84578.patch.5844ea85c3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84578#discussion_r405481843
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -0,0 +1,99 @@
> [...]
> +        MEILI_HTTP_ADDR = "${cfg.listenAddress}:${toString cfg.listenPort}";
> +        MEILI_MASTER_KEY = mkIf (cfg.masterKey != null) (toString cfg.masterKey);
> +        MEILI_NO_ANALYTICS = toString cfg.noAnalytics;
> +        MEILI_ENV = cfg.environment;
> +      };
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/meilisearch";
> +        User = "meilisearch";

You didn't specify `Group`.
