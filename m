From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpair: force use of pytest_3
Date: Sun, 28 Apr 2019 11:56:59 +0000
Message-ID: <60326.rc279191411@nixpkgs.nixlore.dev>
In-Reply-To: <60326.rc279186577@nixpkgs.nixlore.dev>
References: <60326@nixpkgs.nixlore.dev> <60326.rc279186577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60326#discussion_r279191411
X-GitHub-Login: risicle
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

I think this is a quirk of `pytestrunner` tending to be included in the `setup_requires` section of `setup.py` when really it's only significant at check-time. The problem with including it in `propagatedBuildInputs` is just that - it means `pytestrunner` and `pytest` will get propagated to all depending packages, which is totally unnecessary and what's more will likely cause collisions between `pytest` and `pytest_3` further down the tree (this already happens elsewhere and needs fixing).

Of course, the fun thing is that `pytestrunner` isn't actually used by this derivation - it doesn't seem to have been configured correctly by the upstream author. Hence why we have a manual `checkPhase` below. The only reason it's here in `buildInputs` is to placate `setup.py` which insists it's necessary.
