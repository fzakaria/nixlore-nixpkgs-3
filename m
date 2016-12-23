From: "non-Jedi" <non-Jedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.livereload: init at 2.5.0
Date: Fri, 23 Dec 2016 22:00:53 +0000
Message-ID: <21377.rc93804937@nixpkgs.nixlore.dev>
In-Reply-To: <21377.patch.4ae23aaf3ce5@nixpkgs.nixlore.dev>
References: <21377@nixpkgs.nixlore.dev> <21377.patch.4ae23aaf3ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21377#discussion_r93804937
X-GitHub-Login: non-Jedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13825,6 +13825,28 @@ in {
>      };
>    };
>  
> +  livereload = buildPythonPackage rec {
> +    name = "livereload-${version}";
> +    version = "2.5.0";
> +
> +    src = pkgs.fetchFromGitHub {

Using fetchFromGitHub since the pypi package does not include tests.
