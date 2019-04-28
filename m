From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpair: force use of pytest_3
Date: Sun, 28 Apr 2019 12:50:08 +0000
Message-ID: <60326.rc279193468@nixpkgs.nixlore.dev>
In-Reply-To: <60326.rc279186577@nixpkgs.nixlore.dev>
References: <60326@nixpkgs.nixlore.dev> <60326.rc279186577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60326#discussion_r279193468
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpair/default.nix b/pkgs/development/python-modules/fastpair/default.nix
> @@ -11,9 +11,9 @@ buildPythonPackage {
>      sha256 = "1pv9sxycxdk567s5gs947rhlqngrb9nn9yh4dhdvg1ix1i8dca71";
>    };
>  
> -  buildInputs = [ pytestrunner ];
> +  buildInputs = [ (pytestrunner.override { pytest = pytest_3; }) ];

>  The problem with including it in `propagatedBuildInputs` is just that - it means `pytestrunner`and `pytest` will get propagated to all depending packages, which is totally unnecessary and what's more will likely cause collisions between `pytest` and `pytest_3` further down the tree (this already happens elsewhere and needs fixing).

I didn't mean to put it in `propagatedBuildInputs` it should just be a `nativeBuildInputs`.
Doing the former would obviously cause collisions, as you stated, and `pytest` isn't a runtime dependency so it wouldn't belong there anyway.

> Of course, the fun thing is that `pytestrunner` isn't actually used by this derivation - it doesn't seem to have been configured correctly by the upstream author. Hence why we have a manual `checkPhase` below. The only reason it's here in `buildInputs` is to placate setup.py which insists it's necessary.

I'm usually partial with just patching it out of `setup_requires` and into `tests_require`.
I think they're just missing aliasing `pytest` to `test` and it would just work without the custom `checkPhase`.
