From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-cms: 5.0.6 -> 5.1.3
Date: Fri, 18 Dec 2026 20:26:23 +0000
Message-ID: <600849.rc4982879595@nixpkgs.nixlore.dev>
In-Reply-To: <600849.patch.58b7c6cfb49a@nixpkgs.nixlore.dev>
References: <600849@nixpkgs.nixlore.dev> <600849.patch.58b7c6cfb49a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600849#discussion_r4982879595
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cms/default.nix b/pkgs/development/python-modules/django-cms/default.nix
> @@ -11,32 +11,45 @@
> [...]
>    gettext,
>    iptools,
> +  setuptools-scm,
>  }:
> 
> +let
> +  # django-cms requires django-treebeard<6
> +  django-treebeard' = django-treebeard.overridePythonAttrs (old: {

https://github.com/NixOS/nixpkgs/pull/421201
