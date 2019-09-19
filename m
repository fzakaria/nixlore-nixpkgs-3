From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pymupdf: init at 1.16.2
Date: Thu, 19 Sep 2019 09:25:25 +0000
Message-ID: <69085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69085
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python bindings for mupdf. Provides the fitz module for
https://github.com/dsanson/termpdf.py that I am trying to package.

NB: when packaging termpdf.py (https://github.com/teto/home/blob/master/config/nixpkgs/overlays/pkgs/termpdf/default.nix), it can't `import fitz`
and looking at the .termpdf.py wrapper, I found the addition (sys.argv[0]...), is that normal ?
```
import sys;import site;import functools;sys.argv[0] = '/nix/store/j7aifx4jh1crvj90l93khrzk7llwzqrr-termpdf.py-0.1.1/bin/termpdf.py';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/j7aifx4jh1crvj90l93khrzk7llwzqrr-termpdf.py-0.1.1/lib/python3.7/site-packages','/nix/store/i50wf0cg1l46y4l7x41waypliiapfmry-python3.7-setuptools-41.0.1/lib/python3.7/site-packages'], site._init_pathinfo());
__version__ = "0.1.1"
__license__ = "MIT"
```
###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69085
base-commit: b16a186529ba15a114ea9b6de0edab1456d4142f
