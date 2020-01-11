From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocrmypdf: 9.2.0 -> 9.5.0
Date: Sat, 11 Jan 2020 20:52:09 +0000
Message-ID: <77494.r341540707@nixpkgs.nixlore.dev>
In-Reply-To: <77494@nixpkgs.nixlore.dev>
References: <77494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77494#pullrequestreview-341540707
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

fails to execute:
```
$ ./results/ocrmypdf/bin/ocrmypdf --help
Traceback (most recent call last):
  File "/nix/store/vgdm35qmpnhq9pnm1lny59vrc5v8rzkp-ocrmypdf-9.4.0/bin/.ocrmypdf-wrapped", line 6, in <module>
    from ocrmypdf.__main__ import run
  File "/nix/store/vgdm35qmpnhq9pnm1lny59vrc5v8rzkp-ocrmypdf-9.4.0/lib/python3.7/site-packages/ocrmypdf/__init__.py", line 18, in <module>
    from . import helpers, hocrtransform, leptonica, pdfa, pdfinfo
  File "/nix/store/vgdm35qmpnhq9pnm1lny59vrc5v8rzkp-ocrmypdf-9.4.0/lib/python3.7/site-packages/ocrmypdf/leptonica.py", line 67, in <module>
    """
ocrmypdf.exceptions.MissingDependencyError:
        ---------------------------------------------------------------------
        This error normally occurs when ocrmypdf can't find the Leptonica
        library, which is usually installed with Tesseract OCR. It could be that
        Tesseract is not installed properly, we can't find the installation
        on your system PATH environment variable.

        The library we are looking for is usually called:
            liblept-5.dll   (Windows)
            liblept*.dylib  (macOS)
            liblept*.so     (Linux/BSD)

        Please review our installation procedures to find a solution:
            https://ocrmypdf.readthedocs.io/en/latest/installation.html
        ---------------------------------------------------------------------
```
EDIT: should have looked at other reviews xD
