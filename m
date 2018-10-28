From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sun, 28 Oct 2018 21:45:52 +0000
Message-ID: <49228.rc228766844@nixpkgs.nixlore.dev>
In-Reply-To: <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228766844
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,226 @@
> [...]
> +
> +with lib;
> +
> +let
> +
> +  cfg = config.services.rss2email;
> +  conf = pkgs.writeText "rss2email.cfg" (lib.generators.toINI {} ({
> +      DEFAULT = default-config // cfg.configuration // { to = cfg.to; };

Along with the other changes, you can then set the `to` value via `services.rss2email.config.to = cfg.to` in the `config` section of this module.
