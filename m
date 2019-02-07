From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-proxy: init at 1.1.0
Date: Thu, 07 Feb 2019 00:00:11 +0000
Message-ID: <55032.rc254501980@nixpkgs.nixlore.dev>
In-Reply-To: <55032.patch.d5cccaf6f6d3@nixpkgs.nixlore.dev>
References: <55032@nixpkgs.nixlore.dev> <55032.patch.d5cccaf6f6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55032#discussion_r254501980
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-proxy/default.nix b/pkgs/development/python-modules/django-proxy/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "04mvrs2q620vwz1hvcpnbw5gkiv44arb3ygwd6rlmwjawyx6nfiv";
> +  };
> +
> +  # django.core.exceptions.ImproperlyConfigured (path issue with DJANGO_SETTINGS_MODULE?)

Perhaps paste the output?

It could be that you need to set the environment variable during the `checkPhase`.
