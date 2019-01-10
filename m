From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Thu, 10 Jan 2019 22:16:59 +0000
Message-ID: <53599.rc246941469@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc246697849@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc246697849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r246941469
X-GitHub-Login: worldofpeace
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

Wasn't sure, `pytestrunner` instructs people to do this https://github.com/pytest-dev/pytest-runner#usage
