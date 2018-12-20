From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyu2f: init at 0.1.4
Date: Thu, 20 Dec 2018 20:41:38 +0000
Message-ID: <52590.rc243410855@nixpkgs.nixlore.dev>
In-Reply-To: <52590.patch.53ed1eca1237@nixpkgs.nixlore.dev>
References: <52590@nixpkgs.nixlore.dev> <52590.patch.53ed1eca1237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52590#discussion_r243410855
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyu2f/default.nix b/pkgs/development/python-modules/pyu2f/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "12d1260ccd7cfd7a987fc1ad84667770efd6b422cec47fe8eda18d5d52ff6bd3";
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  buildInputs = [ six mock pyfakefs unittest2 ];

These appear to only be to used for tests https://github.com/google/pyu2f/blob/8742d798027a21cbde0704aac0e93269bad2c3d0/setup.py#L42 so they belong in `checkInputs`.

Things in `checkInputs` actually get added to `buildInputs` but only when tests are enabled.
Which they are enabled by default in nixpkgs for python.
