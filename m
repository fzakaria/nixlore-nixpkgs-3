From: "non-Jedi" <non-Jedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: pint: init at 0.7.2
Date: Mon, 14 Nov 2016 18:24:35 +0000
Message-ID: <20396.rc87861014@nixpkgs.nixlore.dev>
In-Reply-To: <20396.rc87758842@nixpkgs.nixlore.dev>
References: <20396@nixpkgs.nixlore.dev> <20396.rc87758842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20396#discussion_r87861014
X-GitHub-Login: non-Jedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14909,6 +14909,20 @@ in {
> [...]
> +
> +    meta = {
> +      description = "Physical quantities module";
> +      license = licenses.bsd3;
> +    };
> +
> +    src = pkgs.fetchurl {
> +      url = "https://pypi.python.org/packages/c5/e5/1c317a30e51810d6ac1d744a6c232569c5a06d4478bdd20c2f0614d117e7/Pint-0.7.2.tar.gz";

Could use `url = "mirror://pypi/c5/e5/1c317a30e51810d6ac1d744a6c232569c5a06d4478bdd20c2f0614d117e7/Pint-${version}.tar.gz";` if that's preferable. This package doesn't seem to use the same URL scheme on pypi as others.
