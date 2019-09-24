From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 24 Sep 2019 18:10:41 +0000
Message-ID: <53416.rc327760938@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc322037112@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc322037112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r327760938
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,565 @@
> [...]
> +      django = super.django_2_2;
> +
> +			# Needs
> +			#  pillow 5.4 ?
> +			#  mutagen 1.42 ?
> +
> +      # celery package tests fail
> +      celery = super.celery.overridePythonAttrs(old: rec { doCheck = false; });

fixed for the two packages
