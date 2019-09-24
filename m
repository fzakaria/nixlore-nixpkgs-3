From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Matomo (module, package) updates
Date: Tue, 24 Sep 2019 11:10:09 +0000
Message-ID: <69342.rc327554891@nixpkgs.nixlore.dev>
In-Reply-To: <69342.rc327535339@nixpkgs.nixlore.dev>
References: <69342@nixpkgs.nixlore.dev> <69342.rc327535339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69342#discussion_r327554891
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

I don't understand. `phpSocket` is only referenced once throughout `matomo.nix` and it is in documentation. I'll have to checkout your PR and poke around a bit tonight.
