From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nipype: 1.1.5 -> 1.1.7
Date: Wed, 09 Jan 2019 12:33:48 +0000
Message-ID: <53254.rc246365456@nixpkgs.nixlore.dev>
In-Reply-To: <53254.patch.9619e6a7f6cd@nixpkgs.nixlore.dev>
References: <53254@nixpkgs.nixlore.dev> <53254.patch.9619e6a7f6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53254#discussion_r246365456
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nipype/neurdflib.nix b/pkgs/development/python-modules/nipype/neurdflib.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "neurdflib";
> +  version = "5.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname;
> +    version = "5.0.0.post1"; # This is a packaging release. No code has been modified.

Even if it is, what's the harm in using `5.0.0.post1` as the version? It would make auto-upgrades possible.
