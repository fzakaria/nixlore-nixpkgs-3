From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pygobject:_3.24.1_=E2=86=92_3.26.1?=
Date: Mon, 27 Nov 2017 18:44:11 +0000
Message-ID: <32034.rc153285955@nixpkgs.nixlore.dev>
In-Reply-To: <32034.rc153216235@nixpkgs.nixlore.dev>
References: <32034@nixpkgs.nixlore.dev> <32034.rc153216235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32034#discussion_r153285955
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
> @@ -1,50 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "02vzmfxx8nl6dbwzc911wcj7hqspgqz6v9xmq6579vwfla0vaglv";
> +  };
> +
> +  postPatch = ''
> +    # prefix is ${python} by default for some reason
> +    substituteInPlace setup.py --replace '"prefix": self.install_base' "'prefix': '$out'"
> +  '';

Apparently, the problem is caused by pycairo reading an install flag during the build of the wheel. Just like with [passing build flags to bdist_wheel](https://github.com/NixOS/nixpkgs/blob/c0c503ca685f5a70390c8f2bb850e8b9690fab17/pkgs/development/interpreters/python/build-python-package-setuptools.nix#L9), setuptools do not allow passing the install flags either – other than by using hacks like `python setup.py install --root=_temp --prefix=/foo bdist_wheel` ([source](https://quodlibet.duckdns.org/irc/pygobject/python_2017-11-27.log.html#t18:55:09)). Let’s keep patching the source for now.
