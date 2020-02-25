From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [ZHF] pythonPackages.reproject: fix tests
Date: Tue, 25 Feb 2020 21:12:21 +0000
Message-ID: <81037.rc384128674@nixpkgs.nixlore.dev>
In-Reply-To: <81037.patch.dee42c2ab200@nixpkgs.nixlore.dev>
References: <81037@nixpkgs.nixlore.dev> <81037.patch.dee42c2ab200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81037#discussion_r384128674
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
> @@ -24,6 +25,12 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ astropy-helpers cython ];
>  
> +  # Fix tests
> +  patches = [ (fetchpatch {
> +    url = "https://github.com/astropy/reproject/pull/218.patch";

this url isn't stable, please use commit patch
```suggestion
    url = "https://github.com/astropy/reproject/pull/218/commits/4661e075137424813ed77f1ebcbc251fee1b8467.patch";
```
