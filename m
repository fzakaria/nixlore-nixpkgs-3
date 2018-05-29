From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add Bazel buildtools
Date: Tue, 29 May 2018 06:05:25 +0000
Message-ID: <41194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41194
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adds three new derivations for https://github.com/bazelbuild/buildtools .

These are added as three completely separate derivations, even though they're all carbon copies of each other, because the three are independent, so they can be updated independently, and in fact in some cases will have to be updated independently, as a certain version of one of the tools might be incompatible with the other tools built on the same commit.

Still the repetition is pretty ugly, so I'm open to suggestions on how to refactor it.

Also open to suggestions on what the commit message should be, as I don't think the one I've put now is quite in line with the guidelines.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41194
base-commit: 7a23f1accaccdbadfb28da89e00c2489aa96245c
