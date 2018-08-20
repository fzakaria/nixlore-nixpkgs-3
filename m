From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Mon, 20 Aug 2018 23:45:54 +0000
Message-ID: <44340.rc211441093@nixpkgs.nixlore.dev>
In-Reply-To: <44340.patch.32200033a632@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev> <44340.patch.32200033a632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#discussion_r211441093
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch-curator.nix b/nixos/modules/services/search/elasticsearch-curator.nix
> @@ -0,0 +1,94 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.elasticsearch-curator = {
> +      enable = cfg.enable;

You don't need to set this since `enable` is `true` by default and the whole definition is already under a `mkIf`.
