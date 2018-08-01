From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Wed, 01 Aug 2018 09:07:40 +0000
Message-ID: <44276.rc206805970@nixpkgs.nixlore.dev>
In-Reply-To: <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev> <44276.patch.f4e759b066d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#discussion_r206805970
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, buildPythonPackage, fetchPypi, isPy3k, which
> +, django, django_1_8
> +, django_tagging, django_tagging_0_4_3
> +, whisper, pycairo, cairocffi, ldap, memcached, pytz, urllib3, scandir
> +}:
> +if django         != django_1_8
> +|| django_tagging != django_tagging_0_4_3

Can we instead use something like `django.version != "1.8"`?
