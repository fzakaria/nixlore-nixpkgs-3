From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 01 Apr 2020 16:38:55 +0000
Message-ID: <83896.rc401754624@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.5ace72cd6c0b@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.5ace72cd6c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r401754624
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -6,27 +6,27 @@ let
> [...]
>  
> -  phpOptionsExtensions = ''
> -    ${optionalString cfg.caching.apcu "extension=${phpPackages.apcu}/lib/php/extensions/apcu.so"}
> -    ${optionalString cfg.caching.redis "extension=${phpPackages.redis}/lib/php/extensions/redis.so"}
> -    ${optionalString cfg.caching.memcached "extension=${phpPackages.memcached}/lib/php/extensions/memcached.so"}
> -    extension=${phpPackages.imagick}/lib/php/extensions/imagick.so
> -    zend_extension = opcache.so
> -    opcache.enable = 1

Is `opcache.enable = 1` not needed anymore? This isn't part of `extraConfig` anymore AFAICS.
