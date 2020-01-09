From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fresh-rss: init module
Date: Thu, 09 Jan 2020 12:11:50 +0000
Message-ID: <77354.rc364706223@nixpkgs.nixlore.dev>
In-Reply-To: <77354.rc364689520@nixpkgs.nixlore.dev>
References: <77354@nixpkgs.nixlore.dev> <77354.rc364689520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77354#discussion_r364706223
X-GitHub-Login: aanderse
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

Some modules only provide `nginx` configuration, some only provide `httpd. Some provide neither. I find this situation regrettable and hope for a day where sysadmins can easily choose and modules support either option.
