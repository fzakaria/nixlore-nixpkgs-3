From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 01:58:31 +0000
Message-ID: <49228.rc228779790@nixpkgs.nixlore.dev>
In-Reply-To: <49228.rc228766817@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.rc228766817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228779790
X-GitHub-Login: Ekleog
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

This is possible indeed, but it moves the module farther away from upstream configuration, as upstream configuration just doesn't add a `to`, and I tried to replicate upstream behavior as well as possible… now you're right, there's little else that could legitimately be done other than using the system-wide `to`, so I guess this won't change visible behavior :)
