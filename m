From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Thu, 10 Jan 2019 10:01:01 +0000
Message-ID: <53599.rc246697849@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.0756066b1b5d@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.0756066b1b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r246697849
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrsistent/default.nix b/pkgs/development/python-modules/pyrsistent/default.nix
> @@ -16,14 +16,12 @@ buildPythonPackage rec {
> [...]
> -  checkInputs = [ pytest hypothesis ];
> -  checkPhase = ''
> -    pytest
> -  '';
> +  checkInputs = [ pytestrunner pytest hypothesis ];
> +
> +  # pytestrunner is only needed to run tests
> +  patches = [ ./no-setup-requires-pytestrunner.patch ];

Did you submit that upstream?
