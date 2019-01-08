From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 19:02:36 +0000
Message-ID: <53599.rc246114345@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc245966390@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc245966390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r246114345
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrsistent/default.nix b/pkgs/development/python-modules/pyrsistent/default.nix
> @@ -15,11 +16,13 @@ buildPythonPackage rec {
>      sha256 = "5a31f6b093da3401fefdeb53a0980e3145bb9d2bf852b579cc7b39c7f0016c87";
>    };
>  
> +  nativeBuildInputs = [ pytestrunner ];

I think it's because it's necessary even if you're not running tests, just to run `setup.py`. It's in `setup_requires` [here](https://github.com/tobgu/pyrsistent/blob/b3d0c27554595a1c1edc781adefcf029632bdb45/setup.py#L82) and it fails the build when I move it to `checkInputs` if I also set `doCheck = false;`.
