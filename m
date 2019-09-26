From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Thu, 26 Sep 2019 00:41:54 +0000
Message-ID: <53416.rc328394858@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r293432647@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r293432647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r328394858
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-dynamic-preferences/default.nix b/pkgs/development/python-modules/django-dynamic-preferences/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "django-dynamic-preferences";
> +  version = "1.7.1";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1z2dndkpypk4pvb0byh5a771vgp50vn8g1rbk5r3sml6dm4wcn7s";
> +  };
> +  buildInputs = [ six django persisting-theory ];

These should all be `propagatedBuildInputs`
* https://github.com/EliotBerriot/django-dynamic-preferences/blob/develop/setup.py#L39
