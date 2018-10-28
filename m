From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sun, 28 Oct 2018 21:44:55 +0000
Message-ID: <49228.rc228766817@nixpkgs.nixlore.dev>
In-Reply-To: <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228766817
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,226 @@
> [...]
> +            url = mkOption {
> +              type = types.str;
> +              description = "The URL at which to fetch the feed.";
> +            };
> +
> +            to = mkOption {
> +              type = with types; nullOr str;
> +              default = null;

Along with the `config` change, you can then make these changes here:
- Change the type to `str`
- Remove the default value here
- Set the default by doing `to = mkDefault cfg.to;` in the `config` section of the submodule.
