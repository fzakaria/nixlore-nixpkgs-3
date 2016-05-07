From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sympy and mathics update
Date: Sat, 07 May 2016 18:38:15 +0000
Message-ID: <15294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15294
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

https://pypi.python.org/pypi/Mathics and https://pypi.python.org/pypi/sympy claim support for all python versions on nixpkgs except 2.6 for mathics. Also mathics claims support for pypy.

https://github.com/mathics/Mathics/commit/0b0716bb72bf8be2afa3ead4c76c6a16dcaab29e was added bumping mathics' sympy to 1.0, so it should be safe to do that ourselves?

galgebra is now not a part of sympy https://github.com/sympy/sympy/wiki/release-notes-for-1.0

Sympy's isympy script suggests ipython. possible improvement.

The mathics tests ran fine without the console patch, so I removed it.

Sympy has 11 Xpassed https://github.com/sympy/sympy/wiki/Running-tests

pypy: builds and tests fine, but **wrapper is setting the PYTHONPATH for the scripts wrong** (it's just including's pypy's own site-packages), but setting up a nix-shell with them imported works. Not sure if something wrong pypy in general or this specific build. 

edit: seems to be a pypy problem.

py26: python marked broken, mathics say don't support 

py27: tests fine

py32: setuptools build fails

py33: tests fine

py34: tests fine

py35: tests fine

maintainers @benley @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15294
base-commit: 1d2fcde841a602332a61cb39c4db5ca7aa6616ab
