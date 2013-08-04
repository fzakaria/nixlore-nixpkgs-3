From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Sun, 04 Aug 2013 19:59:31 +0000
Message-ID: <792.c22077756@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-22077756
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chaoflow: The mypython alias is not a bad idea, but I'd prefer if there was some interactive python interpreter that would pick this up _by default_, similarly to how shells pick up programs installed with nix-env -i thisprogram. It's not like it would pick up _all python dependencies_ of stuff you install, only the python stuff you have actively installed to your profile. NixOS users can put that alias in environment.shellInit, but those just using nixpkgs must manage the alias "manually".

Regarding multiple ways of setting up python environments, what exactly are they? I know of myEnvFun and buildEnv. Are there more? myEnvFun/buildEnv are general concepts which is useable for much more than python. But only when using python is this the _only_ way to create an environment (AFAIK). For interactive shells, just a simple "nix-env -i git" is enough to make "git" available to all shells, but it's not that simple for interactive python shells (yet).

I feel that for python we have "skipped as step" in the type of environments we can set up. I think the nix profile is the primary environment (it is simple to set up) and then when you need more advanced stuff, _then_ you go for e.g. myEnvFun.

@chaoflow: pkgs.python doesn't pull in recursivePthLoader for me either, but when you combine it with a python module in a myEnvFun environment you get it. I was just surprised by that fact, because I thought pkgs.python would never use recursivePthLoader. But now I understand now that recursivePthLoader is used to load dependencies of python modules. (Btw, are there other ways to manage these dependencies?)

I think I should add that myEnvFun doesn't create "pure" environments. Currently it _extends_ shell PATH, it doesn't _replace_ it. I don't mind this behaviour. It puts the old PATH at the very end of the new PATH, so it can override stuff that might be installed in profiles. If we extend the same prinsiple to python, it is not necessarily a bad thing that python modules you have installed in your profile are visible in myEnvFun environments. If you have installed a module in your profile and then put a different module in myEnvFun, you get the one specified in myEnvFun. This is good.

To sum up, I feel we currently treat python different from shell/perl and I don't see any reasons why. This patch (and the to-be-patch for NixOS) just tries to even things out. And make simple things simple ;-)
