From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wallabag: init
Date: Sun, 10 Mar 2019 00:44:24 +0000
Message-ID: <54863.rc264019641@nixpkgs.nixlore.dev>
In-Reply-To: <54863.patch.3091fa64c375@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev> <54863.patch.3091fa64c375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863#discussion_r264019641
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wallabag.nix b/nixos/tests/wallabag.nix
> @@ -0,0 +1,71 @@
> [...]
> +          domain_name: http://wallabag
> +          database_driver: pdo_pgsql
> +          database_driver_class: ~
> +          database_host: localhost
> +          database_port: null
> +          database_name: wallabag
> +          database_user: wallabag
> +          database_password: password

Is there a way to not put the database password in the store? I'm thinking it might make sense to just pass the path to the wallabag config file instead of passing the whole file here, in a manner similar to `networking.supplicant.*.configFile.path`, for security reasons.
