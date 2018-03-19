From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Pyomo: init at 5.4.3
Date: Mon, 19 Mar 2018 13:10:51 +0000
Message-ID: <37372.rc175427485@nixpkgs.nixlore.dev>
In-Reply-To: <37372.rc175419789@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev> <37372.rc175419789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372#discussion_r175427485
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyutilib/default.nix b/pkgs/development/python-modules/pyutilib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [ nose six ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "17rynkkq728b7iy65m2rz9gcycipk0r8xiplfb5lvg5l27zm52gv";
> +  };
> +
> +  doCheck = false;

Then you need to set an appropriate `checkPhase`, something like `test.pyutilib --cat=all`: https://github.com/PyUtilib/pyutilib/blob/master/.travis.yml
