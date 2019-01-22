From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 22 Jan 2019 00:41:51 +0000
Message-ID: <53599.rc249610755@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc245966390@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc245966390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r249610755
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrsistent/default.nix b/pkgs/development/python-modules/pyrsistent/default.nix
> @@ -15,11 +16,13 @@ buildPythonPackage rec {
>      sha256 = "5a31f6b093da3401fefdeb53a0980e3145bb9d2bf852b579cc7b39c7f0016c87";
>    };
>  
> +  nativeBuildInputs = [ pytestrunner ];

I realised now, that I do that in my Python packages, doing conditional requirement for pytestrunner in the `setup.py`. Although I wonder why is pytestrunner needed in `setup_requires` anyway? Why not just `test_requires`. Maybe some technical limitation in pytestrunner/setup.py.
