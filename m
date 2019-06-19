From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycategories: init at 1.2.0
Date: Wed, 19 Jun 2019 20:16:32 +0000
Message-ID: <63503.rc295504701@nixpkgs.nixlore.dev>
In-Reply-To: <63503.patch.e37eddc8c0cf@nixpkgs.nixlore.dev>
References: <63503@nixpkgs.nixlore.dev> <63503.patch.e37eddc8c0cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63503#discussion_r295504701
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycategories/default.nix b/pkgs/development/python-modules/pycategories/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1vkza285jr2qzzq6bnyas93xx6my8rn3smc3vsdwa6kxx660l96w";
> +  };
> +
> +  nativeBuildInputs = [ pytestrunner ];
> +  buildInputs = [ (import ./infix.nix { inherit buildPythonPackage lib fetchPypi; }) ];
> +  checkInputs = [ pytest pytestcov ];
> +  # Python packages don't have a checkPhase, only an installCheckPhase

`checkPhase` is actually used as the `installCheckPhase` in python packages, so this is in fact disabling the execution of any tests present.
