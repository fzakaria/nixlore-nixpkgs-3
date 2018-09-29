From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.makeOverridable: Propagate function arguments
Date: Sat, 29 Sep 2018 19:35:57 +0000
Message-ID: <47535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47535
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously when using `.override` of overridable derivations, it was
impossible to know which arguments it accepts, because the function
argument aren't propagated:
```nix
lib.functionArgs pkgs.hello.override
-> { }

pkgs.hello.override { foo = 0; }
-> # error: anonymous function at /nixpkgs/pkgs/applications/misc/hello/default.nix:1:1 called with unexpected argument 'foo', at /nixpkgs/lib/customisation.nix:69:12

pkgs.hello.override { stdenv = pkgs.gccStdenv; }
-> { name = "hello-2.10"; ... }
```
With this change, lib.functionArgs works according to intuition:
```nix
lib.functionArgs pkgs.hello.override
-> { fetchurl = false; stdenv = false; }
```
Note that builtins.functionArgs does not work with this:
```nix
builtins.functionArgs pkgs.hello.override
-> # error: 'functionArgs' requires a function, at (string):1:21
```
This is due to how `lib.setFunctionArgs` is implemented: It actually
creates an attribute set with an attribute `__functor` for the function
and `__functionArgs` for the arguments. Nix can pretend such attributes to
be functions when they have `__functor`, but `builtins.functionArgs` doesn't
automatically use `__functionArgs`. That's why `lib.functionArgs` needs to
be used, which checks for the `__functionArgs` attribute.

Ping @Profpatsch @cleverca22 @nbp @shlevy

###### Motivation for this change
@unode asked on IRC whether it was possible to get available `.override` arguments.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47535
base-commit: 18db34f09bd03fa8f3bb2549c93d190e79b50a5f
