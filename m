From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Wed, 29 Aug 2018 15:20:07 +0000
Message-ID: <45644.rc213722070@nixpkgs.nixlore.dev>
In-Reply-To: <45644.rc213720084@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev> <45644.rc213720084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#discussion_r213722070
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -437,6 +439,8 @@ in {
>  
>    pymatgen = callPackage ../development/python-modules/pymatgen { };
>  
> +  PyMsgBox = callPackage ../development/python-modules/PyMsgBox { };

Yes, I can change the dir name. How about adding below that:
```
pymsgbox = PyMsgBox;
```
I've heard the package name should be equal to the name in PyPI, so that's why I thought it should be available at least as `PyMsgBox`.
