From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Pyomo: init at 5.4.3
Date: Tue, 20 Mar 2018 12:18:55 +0000
Message-ID: <37372.rc175744310@nixpkgs.nixlore.dev>
In-Reply-To: <37372.patch.f663b1b09db5@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev> <37372.patch.f663b1b09db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372#discussion_r175744310
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyomo/default.nix b/pkgs/development/python-modules/pyomo/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  propagatedBuildInputs = [ pyutilib ply appdirs ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "08hgpf8fs8n8zlpmv3zlcgdw6306ymq1m9ma92v3x5nqnkhqfa3j";
> +  };
> +
> +  # Tests try to install packages

This probably means you have to add them to `checkInputs`.
