From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdf2image: 1.0.0 -> 1.3.1
Date: Fri, 04 Jan 2019 22:54:31 +0000
Message-ID: <52951.rc245442905@nixpkgs.nixlore.dev>
In-Reply-To: <52951.patch.f94016eb84d1@nixpkgs.nixlore.dev>
References: <52951@nixpkgs.nixlore.dev> <52951.patch.f94016eb84d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52951#discussion_r245442905
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdf2image/default.nix b/pkgs/development/python-modules/pdf2image/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildPythonPackage rec {
>    pname = "pdf2image";
> -  version = "1.0.0";
> +  version = "1.3.1";
>  
>    buildInputs = [ pillow poppler_utils ];

`pillow` should be a `propagatedBuildInputs` https://github.com/Belval/pdf2image/blob/8cf6e7773359521c07a82cee786532d918273b2e/setup.py#L48

Not sure about `poppler_utils` though.
