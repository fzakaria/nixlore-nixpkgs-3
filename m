From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Wed, 19 Oct 2016 22:58:06 +0000
Message-ID: <19703.rc84185234@nixpkgs.nixlore.dev>
In-Reply-To: <19703.patch.3c3bd649906f@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev> <19703.patch.3c3bd649906f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#discussion_r84185234
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/lighttpd/nextcloud.nix b/nixos/modules/services/web-servers/lighttpd/nextcloud.nix
> @@ -0,0 +1,118 @@
> [...]
> +    };
> +
> +    services.phpfpm.poolConfigs = {
> +      nextcloud = ''
> +        listen = ${phpfpmSocketName}
> +        listen.group = lighttpd
> +        user = lighttpd
> +        group = lighttpd

The php-fpm pool of Nextcloud should probably have at least its own user for security.
