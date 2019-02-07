From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pythonPackages.django-storages: init at 1.7.1
Date: Thu, 07 Feb 2019 00:37:11 +0000
Message-ID: <55030.rc254509365@nixpkgs.nixlore.dev>
In-Reply-To: <55030.patch.1f956808b1ab@nixpkgs.nixlore.dev>
References: <55030@nixpkgs.nixlore.dev> <55030.patch.1f956808b1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55030#discussion_r254509365
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-storages/default.nix b/pkgs/development/python-modules/django-storages/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "django-storages";
> +  version = "1.7.1";
> +
> +  disabled = isPyPy;
> +
> +  src = fetchFromGitHub {

Why github? The tarball on pypi looks fine after inspection.
