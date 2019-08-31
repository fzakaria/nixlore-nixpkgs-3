From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: Switch to lib.makeScope for `overrideScope` support
Date: Sat, 31 Aug 2019 16:07:02 +0000
Message-ID: <67422.c526842373@nixpkgs.nixlore.dev>
In-Reply-To: <67422@nixpkgs.nixlore.dev>
References: <67422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67422#issuecomment-526842373
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm I'm not sure I'm getting what you're saying @FRidh, but maybe it's that if I define `jupyterlab` in `top-level/all-packages.nix`, I can apply an overlay to the python package set before using `callPackage`, therefore achieving the same deep override as shown above, but without having to change anything in the python package set. This would mean `pkgs.pythonPackages.jupyterlab` would be removed in favor of `pkgs.jupyterlab` with custom python overrides. Is that what you mean?

I still feel like this functionality could be useful though, and it's already built into the `makeScope` function which is commonly used for package sets. It essentially allows adding overlays to already constructed package sets, which can make it more ergonomic in some cases, e.g. when you only receive a python package set in a function but need to add an overlay to it and you don't know where it came from.
