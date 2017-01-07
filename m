From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: do not use pip to install wheels in buildPythonPackage
Date: Sat, 07 Jan 2017 16:57:05 +0000
Message-ID: <21736.c271095301@nixpkgs.nixlore.dev>
In-Reply-To: <21736@nixpkgs.nixlore.dev>
References: <21736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21736#issuecomment-271095301
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for 1. i would expect no network action possible while building the environment (in order to stay reasonably close to the real env)

How would you do that in `nix-shell`? Anyway, that is something to discuss on the Nix tracker, not here.

> as for installing python packages, it i believe it should be much saver to have a wheel as a output, and use that to generate a target folder

By default we build wheels, and then install the wheels. The wheels can be build in different ways. We could use `python -m wheel install wheel_file.whl` but we have certain arguments we pass to `pip` and I don't know whether `wheel` accepts those.

> unfortunately im not sure how to prototype such a pip-free builder - there would be a need for a stage1 set of setuptools/wheel packages to bootstrap setuptools/wheel wheels and go with the rest

Building the wheel, and installing the wheel is already separated. We only use `pip` for installing the wheel. 
If  `python -m wheel install wheel_file.whl` would be sufficient we could get rid of `pip`.

Bootstrapping isn't such a big problem; that's basically just unzipping the wheels as we do already.
