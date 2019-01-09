From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nipype: 1.1.5 -> 1.1.7
Date: Wed, 09 Jan 2019 20:21:33 +0000
Message-ID: <53254.rc246525526@nixpkgs.nixlore.dev>
In-Reply-To: <53254.rc246365554@nixpkgs.nixlore.dev>
References: <53254@nixpkgs.nixlore.dev> <53254.rc246365554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53254#discussion_r246525526
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nipype/neurdflib.nix b/pkgs/development/python-modules/nipype/neurdflib.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # Python 2 syntax
> +  # Failing doctest
> +  doCheck = false;
> +
> +  checkPhase = ''
> +    ${python.interpreter} run_tests.py
> +  '';
> +}

Why? It is not exposed in `python-packages.nix`.
