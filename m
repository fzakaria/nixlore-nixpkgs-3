From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Pyomo: init at 5.4.3
Date: Mon, 19 Mar 2018 13:07:41 +0000
Message-ID: <37372.rc175426727@nixpkgs.nixlore.dev>
In-Reply-To: <37372.rc175419928@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev> <37372.rc175419928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372#discussion_r175426727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyutilib/default.nix b/pkgs/development/python-modules/pyutilib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "PyUtilib";
> +  name = "${pname}-${version}";
> +  version = "5.6.2";
> +
> +  propagatedBuildInputs = [ nose six ];

Indeed, that's a mistake on their side probably: https://github.com/PyUtilib/pyutilib/blob/master/setup.py#L42
~Please also note the additional requirements for Python 2.~ I just saw that's only for python<2.7 which isn't available in Nixpkgs. So no additional dependencies.
