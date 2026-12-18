From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-cms: 5.0.6 -> 5.1.3
Date: Fri, 18 Dec 2026 20:26:10 +0000
Message-ID: <600849.rc4982877390@nixpkgs.nixlore.dev>
In-Reply-To: <600849.patch.58b7c6cfb49a@nixpkgs.nixlore.dev>
References: <600849@nixpkgs.nixlore.dev> <600849.patch.58b7c6cfb49a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600849#discussion_r4982877390
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cms/default.nix b/pkgs/development/python-modules/django-cms/default.nix
> @@ -11,32 +11,45 @@
> [...]
> +  ];
> 
>    dependencies = [
>      django
>      django-classy-tags
>      django-formtools
> -    django-treebeard
> +    django-treebeard'

> Only unversioned attributes (e.g. `pydantic`, but not `pydantic_1`) can be included in `dependencies`,  since due to `PYTHONPATH` limitations we can only ever support a single version for libraries  without running into duplicate module name conflicts.
