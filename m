From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.nevergrad: init at 0.3.2
Date: Mon, 30 Mar 2020 13:19:14 +0000
Message-ID: <80424.c605993837@nixpkgs.nixlore.dev>
In-Reply-To: <80424@nixpkgs.nixlore.dev>
References: <80424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80424#issuecomment-605993837
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a new release of `nevergrad` (0.4.0) so I tried to package it but it now depends on a pre-built binary package (fcmaes) and I don't know how to package that correctly.
> So I'm afraid I have to give up with this package.

Re ``fcmaes``: I took a brief glance at it [GitHub link](https://github.com/dietmarwo/fast-cma-es). You could either package it straight from github (which is a bit harder with installation, see below), or pull it from pypi via ``fetchPypi`` (probably easier, looks like it has the pre-built C++ libraries included).

If you choose to install from GitHub, I would just use a regular python package, with the following additions:
* to ``buildInputs/nativeBuildInputs``: add ``cmake``.
* to ``preBuild``: run the ``install.sh`` script in ``./_fcmaes``
* set ``dontUseCmakeConfigure = true`` at top level of nix script.

I think that should cover it from a quick glance.
