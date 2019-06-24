From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Mon, 24 Jun 2019 21:09:57 +0000
Message-ID: <63634.rc296916871@nixpkgs.nixlore.dev>
In-Reply-To: <63634.rc296844790@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev> <63634.rc296844790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#discussion_r296916871
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -0,0 +1,265 @@
> [...]
> +    };
> +
> +    services.phpfpm.pools.moodle = {
> +      listen = "/run/phpfpm/moodle.sock";
> +      extraConfig = ''
> +        listen.owner = ${config.services.httpd.user};
> +        listen.group = ${config.services.httpd.group};
> +        user = ${user};

Yes this bypasses `mod_php` entirely and implements `php` like `nginx` does. Very desirable for sand boxing.
