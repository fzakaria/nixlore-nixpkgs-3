From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Thu, 30 Aug 2018 16:30:10 +0000
Message-ID: <45644.rc214097767@nixpkgs.nixlore.dev>
In-Reply-To: <45644.rc213720084@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.rc213720084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r214097767
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -437,6 +439,8 @@ in {
>  
>    pymatgen = callPackage ../development/python-modules/pymatgen { };
>  
> +  PyMsgBox = callPackage ../development/python-modules/PyMsgBox { };

I've written this before several times. We prefer to use [normalized names](https://www.python.org/dev/peps/pep-0503/#normalized-names) throughout, because that matches well with the naming we use throughout Nixpkgs. The `pname` to `fetchPypi` however has to match to the filename used because PyPI does not translate that part of the url. If for `fetchPypi` the name cannot be normalized, then it may be more convenient to use the same one for `buildPython*`.
