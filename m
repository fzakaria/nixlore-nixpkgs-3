From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Mon, 09 Sep 2019 00:57:41 +0000
Message-ID: <53416.rc322039006@nixpkgs.nixlore.dev>
In-Reply-To: <53416.patch.66e784b794b9@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.patch.66e784b794b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r322039006
X-GitHub-Login: infinisil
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

Where does this url come from? A comment with the source would be nice
