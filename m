From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.picos: init at 1.2.0
Date: Thu, 19 Sep 2019 15:48:40 +0000
Message-ID: <64529.rc326251017@nixpkgs.nixlore.dev>
In-Reply-To: <64529.rc326210755@nixpkgs.nixlore.dev>
References: <64529@nixpkgs.nixlore.dev> <64529.rc326210755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64529#discussion_r326251017
X-GitHub-Login: tobiasBora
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

Thanks for all reviews. I'm just curious, why do we need `${python.interpreter}`, and not simply `python`? In my mind, nix makes sure that the environment defined in checks contains the good python version, and libraries, and I'd be afraid that `${python.interpreter}` does not contain the newly compiled lib as it seems to be a generic variable. What happens exactly?
