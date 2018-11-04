From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Sun, 04 Nov 2018 13:22:46 +0000
Message-ID: <49721.rc230588567@nixpkgs.nixlore.dev>
In-Reply-To: <49721.rc230578171@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev> <49721.rc230578171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#discussion_r230588567
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2498,16 +2503,19 @@ in {
> [...]
> -  ipython = if isPy27 then self.ipython_5 else self.ipython_6;
> -
> -  ipython_5 = callPackage ../development/python-modules/ipython/5.nix { };
> -
> -  ipython_6 = callPackage ../development/python-modules/ipython { };
> +  ipython = if isPy27 then
> +      callPackage ../development/python-modules/ipython/5.nix { }
> +    else if pythonOlder "3.5" then

Great point with it being no longer supported at the end of the year. Fixed.
