From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mesa: init at 0.8.6
Date: Thu, 17 Oct 2019 11:33:04 +0000
Message-ID: <71244.rc335952275@nixpkgs.nixlore.dev>
In-Reply-To: <71244.rc335911573@nixpkgs.nixlore.dev>
References: <71244@nixpkgs.nixlore.dev> <71244.rc335911573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71244#discussion_r335952275
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesa/default.nix b/pkgs/development/python-modules/mesa/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "mesa";
> +    owner = "projectmesa";
> +    rev = "v${version}";
> +    sha256 = "0d8c636zhswxd91ldlmdxxlyym2fj3bk1iqmpc1jp3hg7vvc7w03";
> +  };
> +
> +  checkInputs = [ pytest ];

OK, I like this. However, this way, `pytest` also runs tests for the examples provided with the library which don't run through due to the following error:
```
_____ ERROR collecting examples/wolf_sheep/wolf_sheep/test_random_walk.py ______
ImportError while importing test module '/build/source/examples/wolf_sheep/wolf_sheep/test_random_walk.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
examples/wolf_sheep/wolf_sheep/test_random_walk.py:11: in <module>
    from random_walk import RandomWalker
E   ModuleNotFoundError: No module named 'random_walk'
```
There seems to be an issue with the path? Any suggestions?

(I pushed it anyways for now.)
