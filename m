From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Thu, 16 Jan 2020 22:48:55 +0000
Message-ID: <77830.rc367690194@nixpkgs.nixlore.dev>
In-Reply-To: <77830.rc367675353@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.rc367675353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r367690194
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -0,0 +1,281 @@
> [...]
> +
> +          locations."~ ^/data/" = {
> +            root = "${cfg.stateDir}";
> +            extraConfig = "internal;";
> +          };
> +
> +          locations."~ ^/lib.*\.(js|css|gif|png|ico|jpg|jpeg)$" = {
> +            extraConfig = "expires 365d;";

That's based on DokuWiki Nginx config: https://www.dokuwiki.org/install:nginx
