From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Matomo (module, package) updates
Date: Tue, 24 Sep 2019 10:16:06 +0000
Message-ID: <69342.rc327535339@nixpkgs.nixlore.dev>
In-Reply-To: <69342.patch.6ea626d3e256@nixpkgs.nixlore.dev>
References: <69342@nixpkgs.nixlore.dev> <69342.patch.6ea626d3e256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69342#discussion_r327535339
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -2,15 +2,14 @@
> [...]
>    dataDir = "/var/lib/${user}";
>    deprecatedDataDir = "/var/lib/piwik";
>  
>    pool = user;
> -  # it's not possible to use /run/phpfpm/${pool}.sock because /run/phpfpm/ is root:root 0770,
> -  # and therefore is not accessible by the web server.
> -  phpSocket = "/run/phpfpm-${pool}.sock";
> +  phpSocket = "/run/phpfpm/${pool}.sock";

You can get rid of this and use `fpm.socket` instead, if I recall correctly.
