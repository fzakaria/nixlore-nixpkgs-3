From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Renames stateVersion to stateEpoch
Date: Sat, 10 Nov 2018 03:20:09 +0000
Message-ID: <50112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50112
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Initially thrown on the wall [2018-10-07](https://logs.nix.samueldr.com/nixos/2018-10-07#1538875683-1538875214;).

This change is to reduce the support questions like this:

> I changed `stateVersion` in my `configuration.nix` and NixOS hasn't been upgraded to the next release. What gives?

Using the release version as a marker to decide between stateful schemas is in itself a good idea, but might not be the best interface to present to the end-users.

Having a monotonically incrementing opaque number will reduce confusion.

The number `100` has been chosen as:

  * It is bigger than 18.09 when compared as a version
  * Allows us to start "at zero" in a new range.

The number would have been `1` if possible, but existing `stateVersion = xx.yy;` makes it harder to implemented in such a way.

Additionally, decoupling the release version makes it so it is possible to have concurrent incompatible changes in `unstable`, while staying compatible, making for a better rolling-release approximation.

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
- ⬜ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ⬜ Tested execution of all binary files (usually in `./result/bin/`)
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Expectations

A bit of bikeshedding. A bit of criticism about the implementation.

Please consider the idea and propose better implementations, but don't hang yourself up on details of the implementation. I'm more interested in the big picture than corner case things. Once the big picture is better unveiled, and everything falls in place, the details can be worked out. Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50112
base-commit: 2a842a1386b81159801086e53032d0cf2f580968
