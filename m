From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] surf: add run-time dependencies to PATH
Date: Sun, 06 Oct 2019 06:04:56 +0000
Message-ID: <70502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70502
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Fix #70410

Surf didn't work if it was run in a pure nix shell because then some of its run-time dependencies weren't found. To be even more extreme, I tested surf as follows:
```
PATH="" `which surf`
```
If I noticed any complaints about commands that couldn't be found, I added them to `PATH` in the wrapper. Not sure if this is common practice, but as far as I understand, this is how applications should be wrapped.

There might still be more run-time dependencies that are missing. I just tested some basic browsing. On the other hand, surf is so minimal that it has basically no other features than entering URL and following links. I tested both.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70502
base-commit: 7e0cf856aa3ad15a86d2e6fd9d6dc46d6ce66a8c
