From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrmypdf: 8.2.3 -> 9.0.3
Date: Sat, 14 Sep 2019 00:30:38 +0000
Message-ID: <68697.rc324404241@nixpkgs.nixlore.dev>
In-Reply-To: <68697.rc324332369@nixpkgs.nixlore.dev>
References: <68697@nixpkgs.nixlore.dev> <68697.rc324332369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68697#discussion_r324404241
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -93,6 +96,8 @@ in buildPythonApplication rec {
>      and not test_old_unpaper'
>    '';
>  
> +  makeWrapperArgs = [ "--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ ghostscript jbig2enc pngquant python3Packages.setuptools qpdf tesseract4 unpaper ]}" ];

It was failing in nix-review without me adding setuptools. I'm just as confused as you.
```
Traceback (most recent call last):
  File "/nix/store/r29hhnh1djfa4kbny14c07qryyhmn9bg-ocrmypdf-8.2.3/bin/.ocrmypdf-wrapped", line 7, in <module>
    from ocrmypdf.__main__ import run_pipeline
  File "/nix/store/r29hhnh1djfa4kbny14c07qryyhmn9bg-ocrmypdf-8.2.3/lib/python3.7/site-packages/ocrmypdf/__init__.py", line 18, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
