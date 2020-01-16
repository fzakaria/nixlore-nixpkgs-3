From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Thu, 16 Jan 2020 22:01:02 +0000
Message-ID: <77830.rc367672918@nixpkgs.nixlore.dev>
In-Reply-To: <77830.patch.8bab2dec10d8@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.patch.8bab2dec10d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r367672918
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -0,0 +1,281 @@
> [...]
> +
> +  cfg = config.services.dokuwiki;
> +  fpm = config.services.phpfpm.pools.dokuwiki;
> +
> +  user = config.services.nginx.user;
> +  group = config.services.nginx.group;
> +
> +  pkg = pkgs.dokuwiki;

This is used only once, so probably not worth burning a variable on it.
