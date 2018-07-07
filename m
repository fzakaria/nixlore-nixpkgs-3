From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] del mesa-darwin: fossil (2012 version)
Date: Sat, 07 Jul 2018 16:28:14 +0000
Message-ID: <43145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43145
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Main point

(2018-06-29) v18.1.3 - `mesa` 
(2012-10-24) v08.0.3 - `mesa-darwin`

I do `mesa` v18 work, and `mesa-darwin` v8 relies on `mesa` and creates conflicts during evaluation.

Good point is - from 2012 to this date it was evaluating - that shows the stability achieved by the Nix approach.
 
_###### Serious jokes_

_I really can not test `mesa-darwin` v8, both because of architecture, and because it is mesa in 2012 edition style._

_I summon the @jtojnar - daedric prince! One of your spheres of influence is guiding forces to cleanse the old, so new comes to the world._

_###### Fun time_
_I, not once, checked everything. Now is the only time I probably ever give myself that fun:_

_- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)_
_- Built on platform(s)_
_   - [x] NixOS_
_   - [x] macOS_
_   - [x] other Linux distributions_
_- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))_
_- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`_
_- [x] Tested execution of all binary files (usually in `./result/bin/`)_
_- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)_
_- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)._

_Yes! I did it! 8)_

Seriously, it conflicts with `mesa`.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43145
base-commit: 4dc44955e8922d0ebcc667ea669375d816a839e1
