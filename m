From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbstripout: moving buildInputs to checkInputs
Date: Sat, 17 Aug 2019 20:40:12 +0000
Message-ID: <66793.rc314958927@nixpkgs.nixlore.dev>
In-Reply-To: <66793.patch.92571e8a5558@nixpkgs.nixlore.dev>
References: <66793@nixpkgs.nixlore.dev> <66793.patch.92571e8a5558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66793#discussion_r314958927
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/nbstripout/default.nix b/pkgs/applications/version-management/nbstripout/default.nix
> @@ -9,7 +9,7 @@ buildPythonApplication rec {
>    # Mercurial should be added as a build input but because it's a Python
>    # application, it would mess up the Python environment. Thus, don't add it
>    # here, instead add it to PATH when running unit tests
> -  buildInputs = [ pytest pytest-flake8 pytest-cram git pytestrunner ];
> +  checkInputs = [ pytest pytest-flake8 pytest-cram git pytestrunner ];

Is `pytestrunner` a `setup_requires`? If so it should be native.
