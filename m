From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Sun, 19 Aug 2018 12:27:37 +0000
Message-ID: <45328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Wanted to modify some xorg.* packages in an overlay, ran into https://github.com/NixOS/nixpkgs/issues/11944. I did a fairly straight forward conversion into `makeScope` / `overrideScope`, but I don't have a good idea of the state of the art in this area.

Additionally discovered that while `pkgs/servers/x11/xorg/default.nix` is auto-generated, it has been manually updated for a few packages. I updated the source lists so that regenerating `default.nix` doesn't change any packages. The exception to this is `xeyes`, which gained a new buildInput. The source lists should be converted to https, but I'd prefer to do that in a separate PR.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45328
base-commit: c7e7e16b3eeb887e1975b5f5f12e884e1366c9d6
