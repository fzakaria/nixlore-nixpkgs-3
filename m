From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Pyomo: init at 5.4.3
Date: Mon, 19 Mar 2018 13:12:44 +0000
Message-ID: <37372.rc175428008@nixpkgs.nixlore.dev>
In-Reply-To: <37372.rc175420375@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev> <37372.rc175420375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372#discussion_r175428008
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12995,6 +12995,10 @@ in {
>  
>    pyopencl = callPackage ../development/python-modules/pyopencl { };
>  
> +  pyomo = callPackage ../development/python-modules/pyomo { };
> +
> +  pyutilib = callPackage ../development/python-modules/pyutilib { };
> +
>    pyproj = callPackage ../development/python-modules/pyproj {

Right... but well `python-packages.nix` is a mess. 
Even if `pyutillib` goes after `pyproj`, there are for example `repoze_who` and `vobject` before `pyproj`, and `kaa-base` and `mmpython` after `pyproj`.
That make it quite tricky to find the right position.
