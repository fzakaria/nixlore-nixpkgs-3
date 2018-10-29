From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 09:58:58 +0000
Message-ID: <49228.rc228860354@nixpkgs.nixlore.dev>
In-Reply-To: <49228.rc228766817@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.rc228766817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228860354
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

Ah, I think your current implementation always just defaults to `cfg.to` though (line 12). So if you want to replicate upstream behavior, you should probably just not set it there instead.
