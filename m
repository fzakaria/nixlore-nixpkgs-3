From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.bokeh: added packaging dependency
Date: Sat, 12 Oct 2019 10:37:07 +0000
Message-ID: <71024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71024
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously Bokeh would build and pass tests, but `import bokeh.plotting` would fail with
```
  File "/nix/store/d7rlq9db362d9zgvrd0rb9x0bhzp0p03-python3.7-bokeh-1.3.4/lib/python3.7/site-packages/bokeh/util/dependencies.py", line 28, in <module>
    from packaging.version import Version as V
ModuleNotFoundError: No module named 'packaging'
```
[Note that `packaging` is in Bokeh's requirements](https://github.com/bokeh/bokeh/blob/761a2b869988f8fe253a755ce50f75a691bc8517/setup.py#L89-L98), and [here is the commit that introduced it](https://github.com/bokeh/bokeh/commit/34800c4745dcff045e21190b649e177825c09fdd#diff-9773c1b6f19d42fd0af19d6913002f4c).

###### Things done
Just added `packaging` to `propagatedBuildInputs`.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I'm inexperienced at all this stuff, sorry if I got anything wrong.

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71024
base-commit: 3c0f64b4b58cd194af687b8e277d528cd47600e7
