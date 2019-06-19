From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycategories: init at 1.2.0
Date: Wed, 19 Jun 2019 23:10:49 +0000
Message-ID: <63503.rc295559569@nixpkgs.nixlore.dev>
In-Reply-To: <63503.rc295504701@nixpkgs.nixlore.dev>
References: <63503@nixpkgs.nixlore.dev> <63503.rc295504701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63503#discussion_r295559569
X-GitHub-Login: jonringer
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

@dmvianna I just made a PR about this for the `msrestazure` repo, you can take a look. It will include tests in the source package, but not wheels. https://github.com/Azure/msrestazure-for-python/pull/133
