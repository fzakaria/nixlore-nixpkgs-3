From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bazel: add update script to update srcDeps from WORKSPACE file
Date: Thu, 13 Jun 2019 11:50:58 +0000
Message-ID: <63077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63077
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an automated updater that can “parse” the bazel WORKSPACE file to dump most dependencies into a JSON file, meaning we don’t have to update dependencies by hand (and also don’t forget when updating bazel).

cc @groodt @uri-canva

After I implemented it, I actually noticed that the bazel build itself doesn’t use these dependencies, only if you want to run the tests afterwards they are needed, and we disabled the tests :(

So the next step is to move the `installTests` into a different derivation, like we do with `passthru.tests`.

@GrahamcOfBorg build bazel.tests

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63077
base-commit: 6e74109b13f57dde059ae59f15a5100ac8cd5b0b
