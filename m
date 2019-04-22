From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pikepdf: init at 1.2.0
Date: Mon, 22 Apr 2019 20:36:05 +0000
Message-ID: <59908.rc277426924@nixpkgs.nixlore.dev>
In-Reply-To: <59908.rc277425325@nixpkgs.nixlore.dev>
References: <59908@nixpkgs.nixlore.dev> <59908.rc277425325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59908#discussion_r277426924
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1rhp66j091px0jvlx817h8csadkmvg26l3y98ccs5cd06xh6ly2p";
> +  };
> +
> +  buildInputs = with python3Packages; [ defusedxml lxml qpdf pybind11
> +                                        setuptools setuptools_scm
> +                                      ];
> +  checkInputs = with python3Packages; [ nose pytest hypothesis pillow ];

This is the error you get if you don't have this:
```bash
$ nix-shell -p 'python3.withPackages (p: [ p.pikepdf ])' -I nixpkgs=$PWD --pure --run 'python3 -c "import pikepdf"'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/697ghwi4qfnl90r1km0566bjcqhjgn3c-python3-3.7.3-env/lib/python3.7/site-packages/pikepdf/__init__.py", line 24, in <module>
    from .models import (
  File "/nix/store/697ghwi4qfnl90r1km0566bjcqhjgn3c-python3-3.7.3-env/lib/python3.7/site-packages/pikepdf/models/__init__.py", line 11, in <module>
    from .metadata import PdfMetadata
  File "/nix/store/697ghwi4qfnl90r1km0566bjcqhjgn3c-python3-3.7.3-env/lib/python3.7/site-packages/pikepdf/models/metadata.py", line 16, in <module>
    from defusedxml.lxml import parse
ModuleNotFoundError: No module named 'defusedxml'
```
