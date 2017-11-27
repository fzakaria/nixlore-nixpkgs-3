From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.salmon and dependencies
Date: Mon, 27 Nov 2017 19:02:46 +0000
Message-ID: <32097.rc153290945@nixpkgs.nixlore.dev>
In-Reply-To: <32097.rc153129202@nixpkgs.nixlore.dev>
References: <32097@nixpkgs.nixlore.dev> <32097.rc153129202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32097#discussion_r153290945
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";
> +  pname = "dnspython";

History. It was simply called `dns` because it was in an expression containing only Python packages. So why duplicate the fact that it its a Python package?

We could introduce an alias and then with 18.09 remove the `dns` attribute.
