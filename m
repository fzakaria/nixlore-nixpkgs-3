From: "tathougies" <tathougies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Enable cross compilation for cpython 2.7
Date: Sun, 11 Nov 2018 18:33:02 +0000
Message-ID: <50245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50245
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

CPython 2.7 cross-compilation currently 'succeeds' but produces a non-working installation. For example, all C modules silently fail to compile. You can see this if you build CPython 2.7 for another architecture (like ARM), and then attempt to import `functools` in the resulting interpreter. You'll get an error like:
```
2018-11-10_16:44:02.47232   File "/nix/store/5kfa26ykmihsllf1crz5v56345pv1zkj-python-2.7.15-armv7l-unknown-linux-musleabihf/lib/python2.7/functools.py", line 10, in <module>
2018-11-10_16:44:02.47236     from _functools import partial, reduce
2018-11-10_16:44:02.47244 ImportError: No module named _functools
```
Python has its own build process, which appears tailored to distributions like ubuntu and debian, not NixOS.

The setup.py script is the culprit here. It attempts to pick up library directories to include on the linker command line. However, it gets confused and picks up the native python library directory. Examining the build output, you'll see that the native modules fail to compile because the `libpython2.7.so` it finds is not of the right architecture. This patch gets rid of all the setup.py library searching logic and replaces it with the library set nixpkgs has already provided us.

Additionally, the `_PYTHON_HOST_PLATFORM` env variable apparently needs to be set to get CPython to recognize it's being cross-compiled to begin with.

With these fixes, importing `functools` now works.

CPython >3 seems to cross-compile fine without any changes.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50245
base-commit: 1de9c8a023a4000e250e07f18d42b900c6db6cf8
