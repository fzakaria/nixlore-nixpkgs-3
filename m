From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.picos: init at 1.2.0
Date: Thu, 19 Sep 2019 16:54:30 +0000
Message-ID: <64529.rc326280124@nixpkgs.nixlore.dev>
In-Reply-To: <64529.rc326210755@nixpkgs.nixlore.dev>
References: <64529@nixpkgs.nixlore.dev> <64529.rc326210755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64529#discussion_r326280124
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picos/default.nix b/pkgs/development/python-modules/picos/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy
> +    cvxopt
> +  ];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    python ${src}/test.py

`${python.interpreter}` is an alias for whatever python interpreter version is being used
`bin/${executable}`. So it's an absolute path to the interpreter which is preferred. Also the python environment is not always that pure.
