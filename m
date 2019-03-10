From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wallabag: init
Date: Sun, 10 Mar 2019 00:36:51 +0000
Message-ID: <54863.rc264019512@nixpkgs.nixlore.dev>
In-Reply-To: <54863.patch.1ca9d06e4177@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev> <54863.patch.1ca9d06e4177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863#discussion_r264019512
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wallabag.nix b/nixos/modules/services/web-apps/wallabag.nix
> @@ -0,0 +1,190 @@
> [...]
> +        type = types.str;
> +        description = ''
> +          Name of the nginx virtualhost to use and setup.
> +        '';
> +      };
> +
> +      poolConfig = mkOption {
> +        type = types.lines;

This could be turned into an attrset that's automatically turned into lines via something like `toKeyValue {} cfg.poolConfig`. This could make the merging behavior more pleasant.
