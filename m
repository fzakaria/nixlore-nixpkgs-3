From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.tensorflow 1.0
Date: Tue, 21 Feb 2017 16:29:15 +0000
Message-ID: <23040.rc102251726@nixpkgs.nixlore.dev>
In-Reply-To: <23040.rc102251617@nixpkgs.nixlore.dev>
References: <23040@nixpkgs.nixlore.dev> <23040.rc102251617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23040#discussion_r102251726
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -20162,6 +20161,22 @@ in {
>      };
>    };
>  
> +  pyext = buildPythonPackage rec {
> +    name = "pyext-${version}";
> +    version = "0.7";
> +    src = pkgs.fetchurl {
> +      url = "https://pypi.python.org/packages/b0/be/9b6005ac644aaef022527ce49617263379e49dbdbd433d1d3dd66d71f570/pyext-0.7.tar.gz";

and can you put this new package in a new file in `pkgs/development/python-modules/pyext/default.nix`
