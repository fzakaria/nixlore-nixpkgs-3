From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 30 Jan 2020 08:50:26 +0000
Message-ID: <78810.rc372821928@nixpkgs.nixlore.dev>
In-Reply-To: <78810.patch.32bf8d41ec7d@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev> <78810.patch.32bf8d41ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#discussion_r372821928
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,537 @@
> [...]
> +    ES_ENABLED = if (cfg.elasticsearch.host != null) then "true" else "false";
> +    ES_HOST = cfg.elasticsearch.host;
> +    ES_PORT = toString(cfg.elasticsearch.port);
> +  } // cfg.extraConfig;
> +
> +  envFile = pkgs.writeText "mastodon.env" (lib.concatMapStrings (s: s + "\n") (
> +    (lib.concatLists (lib.mapAttrsToList (name: value:
> +     if value != null then [

Indentation missed by one
