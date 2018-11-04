From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ovito: init at 3.0.0
Date: Sun, 04 Nov 2018 10:26:44 +0000
Message-ID: <46846.rc230583071@nixpkgs.nixlore.dev>
In-Reply-To: <46846.patch.991fc7cd8507@nixpkgs.nixlore.dev>
References: <46846@nixpkgs.nixlore.dev> <46846.patch.991fc7cd8507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46846#discussion_r230583071
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -422,6 +422,10 @@ in {
>  
>    outcome = callPackage ../development/python-modules/outcome {};
>  
> +  ovito = pkgs.libsForQt5.callPackage ../applications/science/chemistry/ovito {

use `toPythonModule` so it works with `python.withPackages`.
