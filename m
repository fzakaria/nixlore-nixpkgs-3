From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: init
Date: Wed, 08 Apr 2020 12:22:44 +0000
Message-ID: <84578.rc405482589@nixpkgs.nixlore.dev>
In-Reply-To: <84578.patch.5844ea85c3ad@nixpkgs.nixlore.dev>
References: <84578@nixpkgs.nixlore.dev> <84578.patch.5844ea85c3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84578#discussion_r405482589
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    listenPort = mkOption {
> +      description = "MeiliSearch port to listen on.";
> +      default = 7700;
> +      type = types.port;
> +    };
> +
> +    dbPath = mkOption {

If this is just internal application state I'd highly suggest using `DynamicUser` and then removing this option.
