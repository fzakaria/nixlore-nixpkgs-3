From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: fix build
Date: Fri, 02 Feb 2018 18:49:54 +0000
Message-ID: <34537.rc165727328@nixpkgs.nixlore.dev>
In-Reply-To: <34537.patch.d834ae3cbbda@nixpkgs.nixlore.dev>
References: <34537@nixpkgs.nixlore.dev> <34537.patch.d834ae3cbbda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34537#discussion_r165727328
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -14,11 +14,14 @@ buildPythonPackage rec {
> [...]
> -  propagatedBuildInputs = [ Mako packaging pysocks pygments ROPGadget capstone paramiko pip psutil pyelftools pypandoc pyserial dateutil requests tox pandoc unicorn intervaltree ];
> +  propagatedBuildInputs = [ Mako packaging pysocks pygments ROPGadget capstone paramiko pip psutil pyelftools pyserial dateutil requests tox unicorn intervaltree ];
>  
>    disabled = isPy3k;
>    doCheck = false; # no setuptools tests for the package
>  
> +  # Can be removed when 3.12.0 is released
> +  patches = [ ./remove-pypandoc.patch ];

Better use `fetchPatch` with https://github.com/Gallopsled/pwntools/pull/1098.patch.
