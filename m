From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Sun, 02 Feb 2020 21:03:29 +0000
Message-ID: <78810.rc373874855@nixpkgs.nixlore.dev>
In-Reply-To: <78810.rc372821928@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev> <78810.rc372821928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#discussion_r373874855
X-GitHub-Login: happy-river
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

Fixed.
