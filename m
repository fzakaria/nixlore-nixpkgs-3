From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pikepdf: init at 1.2.0
Date: Mon, 22 Apr 2019 20:32:25 +0000
Message-ID: <59908.rc277425745@nixpkgs.nixlore.dev>
In-Reply-To: <59908.patch.7f6f06311815@nixpkgs.nixlore.dev>
References: <59908@nixpkgs.nixlore.dev> <59908.patch.7f6f06311815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59908#discussion_r277425745
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1rhp66j091px0jvlx817h8csadkmvg26l3y98ccs5cd06xh6ly2p";
> +  };
> +
> +  buildInputs = with python3Packages; [ defusedxml lxml qpdf pybind11
> +                                        setuptools setuptools_scm

These should be in `propagatedBuildInputs`
