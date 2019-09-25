From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teamspeak-client: fix stuck build
Date: Wed, 25 Sep 2019 19:43:02 +0000
Message-ID: <69431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69431
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `teamspeak-client` build gets stuck waiting for user input. When the installer gets executed via `echo -e 'q\ny' | sh -xe $src`, it displays the license to the user through `less`, which doesn't receive the `q` properly and stays alive.

To not modify the installer the `less` command will be replaced by a script that only calls `cat` to output the license.

~Shortly after pushing this I realized there was a `read` before the `less` command in the installer, so a missing `\n` was all it took to fix the build.~

Turns out, the first try was the correct fix and using overlays while testing is a bad idea (need to figure out how to disable them temporarily).

Fixes #69415

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"` (no depend pkgs)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @nathanielbaxter

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69431
base-commit: 99b12cfc0818892f74d2f7fe22b9f34b93014915
