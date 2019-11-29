From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crystal: reduce closure size, more robust runtime
Date: Fri, 29 Nov 2019 20:59:02 +0000
Message-ID: <74682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74682
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Crystal depended on the previous version after installation, as well as llvm, causing up to 3-4 versions of crystals to be installed at once.
The fix is to set the `CRYSTAL_LIBRARY_PATH` during build, to avoid reusing the one of the previous version which would be baked into the binary and cause Nix to deem it a dependency.

This also adds changes to the `CRYSTAL_LIBRARY_PATH` of the wrapped `crystal` binary, to provide needed dependencies for the standard library to avoid common issues that would require a separate nix-shell or derivation. It increases closure size a little, but should overall provide a much nicer user experience and for me it's worth it.

Also adding a snapshot of the upcoming `0.32` version, which has a new dependency on `readline` to showcase how we need to make the `generic` more configurable. It's not exposed on top-level for now, and shouldn't cause any build on its own. But I'm using it because of some new features and will bump it next week when the final release is out.

Another change is that I'm using `lib.fix` instead of `let`. This allows overrides to work as expected again, while keeping the ability to pass itself to `buildCrystalPackage`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peterhoeg @david50407

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74682
base-commit: e54d68e6d023a4811a82d3724948ccd58827c3bf
