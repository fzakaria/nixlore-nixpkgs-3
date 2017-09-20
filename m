From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python docs: add an example for a virtualenv and pip through nix-shell
Date: Wed, 20 Sep 2017 07:15:44 +0000
Message-ID: <21837.c330766107@nixpkgs.nixlore.dev>
In-Reply-To: <21837@nixpkgs.nixlore.dev>
References: <21837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21837#issuecomment-330766107
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm always been confused here. The normal python docs mentions things like `withPackages`, `pkgs.python35Packages.python.buildEnv.override` (which do pretty much the same thing) and the only thing they do is create a python with the necessary nix python packages (there's no way to combine it with non-python dependencies?). However you don't actually need this, you can just use a normal `shell.nix` with all the python dependencies placed into the `buildInputs` of `stdenv.mkDerivation` and all of the python packages will be made available to the nix-shell installed python using packageHooks that change the `PYTHONPATH` variable.

So then the question becomes how does pip interact within a nix-shell. By default it simply doesn't work. I would prefer that pip worked similar to Node's npm or PHP's composer or even Haskell's stack, in that dependencies were installed in the current directory. Unfortunately this is not possible without some hacks into `--root` or `--target` or `--prefix` or `--install-option` which is quite complex as well.

The only way I've found that actually works is nix-shell (with `stdenv.mkDerivation` or `python35Packages.buildPythonApplication`) for system dependencies and python dependencies that I don't want to compile via pip + virtualenv and pip for all the other normal pip dependencies. But I thought that there would be a shellHook or something that would change pip to install into the local directory and thus we wouldn't need an extra virtualenv layer in between nix-shell and pip.

There's also the question of what happens when there's a nix installed python dependency like numpy and a numpy specified in the `requirements.txt`. When pip runs an installation, does it respect the fact that numpy already exists, or does it check the version requirements and decides to install a local copy, and if it does, does the resulting python find the virtualenv + pip installed one or the nix supplied one?

Finally there's the various python2nix projects that appears to take existing python projects and generate the necessary nix expressions. I'm not sure if any of these ones work well for creating new python packages for submission to nix in a similar vein to node2nix.

---

I found a way that doesn't require virtualenv. It's a combination of `buildPythonApplication` and usage of `--prefix` option in pip. See this: https://gist.github.com/CMCDragonkai/dcc1b538352624ea690d695ee1ff1528#python
