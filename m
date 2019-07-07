From: "nbardiuk" <nbardiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sun, 07 Jul 2019 11:47:22 +0000
Message-ID: <60436.rc300862784@nixpkgs.nixlore.dev>
In-Reply-To: <60436.rc300846113@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.rc300846113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r300862784
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,80 @@
> [...]
> +          ExecStart = "${exe} ${cfg.wikipath} --listen ${listenParams}";
> +        };
> +      };
> +    };
> +    users.users = mkIf (cfg.user == "tiddlywiki") {
> +      tiddlywiki = {
> +        home = "${cfg.wikipath}";
> +        createHome = true;

I've replaced createHome with tmpfiles rule, under condition that user is tiddlywiki.
