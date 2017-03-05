From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python user documentation: fix code highlighting, use valid Nix expressions
Date: Sun, 05 Mar 2017 17:14:33 +0000
Message-ID: <23535.rc104318039@nixpkgs.nixlore.dev>
In-Reply-To: <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
References: <23535@nixpkgs.nixlore.dev> <23535.patch.7132f8474b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23535#discussion_r104318039
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -101,22 +101,26 @@ On Nix all packages are built by functions. The main function in Nix for buildin
> [...]
> -
> -  src = pkgs.fetchurl{
> -    url = "mirror://pypi/t/toolz/toolz-${version}.tar.gz";
> -    sha256 = "43c2c9e5e7a16b6c88ba3088a9bfc82f7db8e13378be7c78d6c14a5f8ed05afd";
> -  };
> +{
> +  # ...
> +  toolz = buildPythonPackage rec{

While you're at it, you could add a space after the `rec` keyword, for cleaness! :question:
