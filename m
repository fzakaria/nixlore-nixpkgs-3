From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Tue, 29 Nov 2016 06:39:27 +0000
Message-ID: <14237.rc89948888@nixpkgs.nixlore.dev>
In-Reply-To: <14237.patch.02eca485f26f@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev> <14237.patch.02eca485f26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#discussion_r89948888
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5865,6 +5865,48 @@ in modules // {
> [...]
>  
> +  /* This uses mkDerivation instead of buildPythonPackage because the
> +     App Engine SDK isn't packaged for `distutils/setuptools` and doesn't
> +     have a setup.py file. */
> +  google-app-engine-sdk =
> +    if !isPy27
> +    then throw "google-app-engine-sdk requires Python 2.7; it is not supported for interpreter ${python.executable}"
> +    else pkgs.stdenv.mkDerivation rec {

I think you can use `mkPythonDerivation` now
