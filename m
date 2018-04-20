From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypari2: init at 1.1.4
Date: Fri, 20 Apr 2018 08:44:26 +0000
Message-ID: <38782.rc182983585@nixpkgs.nixlore.dev>
In-Reply-To: <38782.rc182822410@nixpkgs.nixlore.dev>
References: <38782@nixpkgs.nixlore.dev> <38782.rc182822410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38782#discussion_r182983585
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari2/default.nix b/pkgs/development/python-modules/cypari2/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0n0mp8qmvvzmfaawg39d3mkyzf65q2zkz7bnqyk4sfjbz4xwc6mb";
> +  };
> +
> +  # This differs slightly from the default python installPhase in that it pip-installs
> +  # "." instead of "*.whl".
> +  # That is because while the default install phase succeeds to build the package,
> +  # it fails to generate the file "auto_paridecl.pxd".

That doesn't work. The default `installPhase` runs:
```
    ${bootstrapped-pip}/bin/pip install *.whl --no-index --prefix=$out --no-cache ${toString installFlags} --build tmpbuild
```
