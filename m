From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wallabag: init
Date: Sun, 10 Mar 2019 00:34:02 +0000
Message-ID: <54863.rc264019469@nixpkgs.nixlore.dev>
In-Reply-To: <54863.patch.1ca9d06e4177@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev> <54863.patch.1ca9d06e4177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863#discussion_r264019469
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wallabag.nix b/nixos/modules/services/web-apps/wallabag.nix
> @@ -0,0 +1,190 @@
> [...]
> +        type = types.path;
> +        default = "/var/lib/wallabag";
> +        description = ''
> +          Data directory.
> +        '';
> +      };
> +
> +      package = mkOption {

I think the semi-consensus we currently have is that if there are not multiple versions of the package already in nixpkgs that could be placed here, then it's better not to expose a `package` option, for eval-time reasons.

AFAIK there is a single `wallabag` package in nixpkgs, so maybe this option should go away.
