From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xfstests: 2018-04-11 -> 2019-09-08
Date: Fri, 13 Sep 2019 15:49:07 +0000
Message-ID: <68674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68674
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Build would fail before because it couldn't find some header.
This is fixed in the new revision - sadly there hasn't been a new release in 8 years.

#68361

###### Things done
Ran a simple test and that runs the tests. I don't know how to interpret the output, but it looks like the program is working.
```
> sudo mkfs.ext4 /dev/sda
> sudo mount /dev/sda /mnt
> sudo env TEST_DIR=/mnt TEST_DEV=/dev/sda ./result/bin/xfstests-check -g quick
......... lots of tests ........
Failed 3 of 478 tests
```
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68674
base-commit: a4bea6db8b428309b1e8d33087b778625fac4dfb
