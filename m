From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_librsvg:_2.42.2_=E2=86=92_2.42.3?=
Date: Tue, 10 Apr 2018 13:04:16 +0000
Message-ID: <38680.rc180411979@nixpkgs.nixlore.dev>
In-Reply-To: <38680.patch.8bf523e17cc6@nixpkgs.nixlore.dev>
References: <38680@nixpkgs.nixlore.dev> <38680.patch.8bf523e17cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38680#discussion_r180411979
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
> @@ -2,22 +2,29 @@
> [...]
> -  postPatch = ''
> -    # we are unable to pass --prefix to bdist_wheel
> -    # see https://github.com/NixOS/nixpkgs/pull/32034#discussion_r153285955
> -    substituteInPlace setup.py --replace '"prefix": self.install_base' "'prefix': '$out'"
> +  # We need to create the pkgconfig file but it cannot be installed as a wheel since wheels
> +  # are supposed to be relocatable and do not support --prefix option
> +  buildPhase = ''
> +    python setup.py build

You should use `${python.interpreter} setup.py build`.
