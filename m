From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rst2html5: init at 1.9.3
Date: Fri, 16 Dec 2016 07:55:04 +0000
Message-ID: <21017.rc92766683@nixpkgs.nixlore.dev>
In-Reply-To: <21017.patch.4a87eae13c65@nixpkgs.nixlore.dev>
References: <21017@nixpkgs.nixlore.dev> <21017.patch.4a87eae13c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21017#discussion_r92766683
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22252,6 +22252,27 @@ in {
> [...]
>  
>  
> +  rst2html5 = buildPythonPackage rec {
> +    name = "rst2html5-${version}";
> +    version = "1.8.2";
> +
> +    src = pkgs.fetchurl {
> +      url = "https://pypi.python.org/packages/bc/33/86da22a1b2fc63403f19567d9e07be311881abeb3e0380d7f6d7faf8b8b6/${name}.tar.gz";

please don't use an url like this because it has to be changed each time when the version changes.
