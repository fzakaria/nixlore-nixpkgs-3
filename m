From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fresh-rss: init module
Date: Thu, 09 Jan 2020 11:28:46 +0000
Message-ID: <77354.rc364689520@nixpkgs.nixlore.dev>
In-Reply-To: <77354.patch.577919b7dcfb@nixpkgs.nixlore.dev>
References: <77354@nixpkgs.nixlore.dev> <77354.patch.577919b7dcfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77354#discussion_r364689520
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fresh-rss.nix b/nixos/modules/services/web-apps/fresh-rss.nix
> @@ -0,0 +1,219 @@
> [...]
> +      settings = {
> +        "listen.owner" = config.services.httpd.user;
> +        "listen.group" = config.services.httpd.group;
> +      } // cfg.poolConfig;
> +    };
> +
> +    services.httpd = {
> +      enable = true;

So it looks like you always activate Apache httpd and use fresh-rss behind it. While this is definitely convenient for quickly getting a full RSS reader service running, it takes away the flexibility.
Other modules like gitea or tt-rss either don't care about the HTTP webserver in front of them at all or do supply a virtual host config for a web server of their choice (in the case of tt-rss it's nginx), but don't enable it by default.
This makes it possible for users to supply an alternative web server frontend.
