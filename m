From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Thu, 01 Aug 2013 21:53:52 +0000
Message-ID: <792.c21972657@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-21972657
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it is not myEnvFun that is pulling in recursivePthLoader, it is python modules that are built with buildPythonPackage.

@chaoflow: It seems you have added and removed recursivePthLoader from propagatedBuildInputs in `<nixpkgs>/pkgs/development/python-modules/generic/default.nix` a couple of times. Can you say something about this? Is it possible to let the python interpreter itself choose whether to use recursivePthLoader? So that for example pkgs.python can be maximally "pure", even with this PR + exporting PYTHON<VERSION>PATH in /etc/profile, and that pkgs.pythonFull or ipython (which is meant for interactive use) can automatically pick up modules installed in nix system/default/user profiles?
