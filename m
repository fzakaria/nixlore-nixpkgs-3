From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pymc3 does not install on macos
Date: Fri, 08 Nov 2019 10:32:41 +0000
Message-ID: <73034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73034
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
pymc3 does not install on macos.

**To Reproduce**
```
bash-3.2$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/19.09.tar.gz -p 'python37.withPackages(ps: with ps; [ numpy pymc3 ])'
...
building '/nix/store/lj3kdvy25ssixzk5yplaqm6jxxqc0vs5-clblas-2.12.drv'...
building '/nix/store/2a521df6qn32nqwkckk4iqjc72g2nvga-g++-wrapped.drv'...
g++: not found
builder for '/nix/store/2a521df6qn32nqwkckk4iqjc72g2nvga-g++-wrapped.drv' failed with exit code 1
cannot build derivation '/nix/store/8iq8qgzh6v04sik3ymizsfmgm7rk85d3-python3.7-Theano-1.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bcabcraxdlbi8jvrm415j27xgx60nbs2-python3-3.7.4-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bcabcraxdlbi8jvrm415j27xgx60nbs2-python3-3.7.4-env.drv' failed
```

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
bash-3.2$ nix run nixpkgs.nix-info -c nix-info -m
error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73034
