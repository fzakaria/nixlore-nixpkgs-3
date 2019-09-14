From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrmypdf: 8.2.3 -> 9.0.3
Date: Sat, 14 Sep 2019 03:12:57 +0000
Message-ID: <68697.rc324410157@nixpkgs.nixlore.dev>
In-Reply-To: <68697.patch.82c4218fe95c@nixpkgs.nixlore.dev>
References: <68697@nixpkgs.nixlore.dev> <68697.patch.82c4218fe95c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68697#discussion_r324410157
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -51,12 +51,14 @@ in buildPythonApplication rec {
> [...]
>      reportlab
>      ruffus
> +    setuptools
> +    tqdm
>    ];
>  
>    checkInputs = with python3Packages; [
> -    hocr-tools

According to the [docs](https://github.com/jbarlow83/OCRmyPDF/blob/eb104b405d7d914b2d007b2a1c51241b22dabfc7/docs/advanced.rst#changing-the-pdf-renderer) it always defaults to `sandwich` so this is fine 👍️
