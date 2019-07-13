From: "nbardiuk" <nbardiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sat, 13 Jul 2019 13:20:13 +0000
Message-ID: <60436.rc303205284@nixpkgs.nixlore.dev>
In-Reply-To: <60436.rc302781978@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.rc302781978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r303205284
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,82 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd = {
> +      services.tiddlywiki = {
> +        description = "TiddlyWiki nodejs server";
> +        after = [ "network.target" "systemd-tmpfiles-setup.service" ];

Agree, removed it
