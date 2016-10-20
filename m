From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Thu, 20 Oct 2016 05:58:32 +0000
Message-ID: <19703.rc84216948@nixpkgs.nixlore.dev>
In-Reply-To: <19703.rc84185234@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev> <19703.rc84185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#discussion_r84216948
X-GitHub-Login: bjornfor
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

What should that user be called? "phpfpm-lighttpd-nextcloud", "phpfpm-nextcloud" or just "nextcloud"?
