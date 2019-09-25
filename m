From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Wed, 25 Sep 2019 19:18:28 +0000
Message-ID: <53416.rc328296394@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc322039006@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc322039006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r328296394
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,565 @@
> [...]
> +    DATABASE_URL=postgresql://funkwhale@:5432/funkwhale
> +    CACHE_URL=redis://127.0.0.1:6379/0
> +    MEDIA_ROOT=${cfg.api.mediaRoot}
> +    STATIC_ROOT=${cfg.api.staticRoot}
> +    DJANGO_SETTINGS_MODULE=config.settings.production
> +    DJANGO_SECRET_KEY=${cfg.api.djangoSecretKey}
> +    RAVEN_ENABLED=${boolToString cfg.enableRaven}
> +    RAVEN_DSN=https://44332e9fdd3d42879c7d35bf8562c6a4:0062dc16a22b41679cd5765e5342f716@sentry.eliotberriot.com/5

This is the funkwhale developpers Raven DSN used to track anomalies. I've converted this to a config parameter with this value as the default.
