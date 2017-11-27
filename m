From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pygobject:_3.24.1_=E2=86=92_3.26.1?=
Date: Mon, 27 Nov 2017 15:33:40 +0000
Message-ID: <32034.rc153230059@nixpkgs.nixlore.dev>
In-Reply-To: <32034.rc153216235@nixpkgs.nixlore.dev>
References: <32034@nixpkgs.nixlore.dev> <32034.rc153216235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32034#discussion_r153230059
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

~~The option seems to be distutils-specific, while this package seems to be using setuptools.~~ Edit: It is actually using distutils, no idea why it does not work.
