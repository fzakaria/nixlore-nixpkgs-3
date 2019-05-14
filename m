From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodePackages: tslint: init at 5.16.0
Date: Tue, 14 May 2019 08:17:31 +0000
Message-ID: <61487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61487
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes #61124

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
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

`tslint` doesn't declare a dependency on `typescript` but requires it in it's module path. The safest way to fix this is probably patching it's package.json or some currently non-existent option in `node2nix`, however I've simply symlinked it into it's module directory here. I believe this is safe based on my understanding of node2nix. If someone knows of a better way to solve this issue, let me know.

I also did some git magic to not update all the node packages in this PR, not sure if that's preferred or not.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61487
base-commit: 03a48d487149e5e86306eb3c887971af8c2b79b1
