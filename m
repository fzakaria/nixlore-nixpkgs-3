From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: fix build
Date: Fri, 02 Feb 2018 19:03:22 +0000
Message-ID: <34537.rc165731045@nixpkgs.nixlore.dev>
In-Reply-To: <34537.rc165727328@nixpkgs.nixlore.dev>
References: <34537@nixpkgs.nixlore.dev> <34537.rc165727328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34537#discussion_r165731045
X-GitHub-Login: kristoff3r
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

Thanks, I didn't realize it existed.
