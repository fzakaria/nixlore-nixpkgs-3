From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pygobject:_3.24.1_=E2=86=92_3.26.1?=
Date: Mon, 27 Nov 2017 14:49:16 +0000
Message-ID: <32034.rc153216396@nixpkgs.nixlore.dev>
In-Reply-To: <32034.rc153216235@nixpkgs.nixlore.dev>
References: <32034@nixpkgs.nixlore.dev> <32034.rc153216235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32034#discussion_r153216396
X-GitHub-Login: FRidh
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

https://stackoverflow.com/questions/5351086/what-exactly-does-the-install-base-parameter-to-setup-py-install-mean
