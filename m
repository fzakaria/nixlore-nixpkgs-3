From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrmypdf: 8.2.3 -> 9.0.3
Date: Fri, 13 Sep 2019 19:14:49 +0000
Message-ID: <68697.rc324332369@nixpkgs.nixlore.dev>
In-Reply-To: <68697.patch.82c4218fe95c@nixpkgs.nixlore.dev>
References: <68697@nixpkgs.nixlore.dev> <68697.patch.82c4218fe95c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68697#discussion_r324332369
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -93,6 +96,8 @@ in buildPythonApplication rec {
>      and not test_old_unpaper'
>    '';
>  
> +  makeWrapperArgs = [ "--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ ghostscript jbig2enc pngquant python3Packages.setuptools qpdf tesseract4 unpaper ]}" ];

```suggestion
  makeWrapperArgs = [ "--prefix PATH ":" ${stdenv.lib.makeBinPath [ ghostscript jbig2enc pngquant qpdf tesseract4 unpaper ]} ];
```

Quoting and we don't need to add setuptools here.
Apparently setuptools is no longer propagated so you need to add it to `propagatedBuildInputs`.
(and drop the propagatedNativeBuildInputs)
