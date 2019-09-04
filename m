From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphviz: stable_release_2.40.1 tag disappeared
Date: Wed, 04 Sep 2019 11:23:13 +0000
Message-ID: <68099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68099
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstream graphviz sources seem to have deleted the release tag for 2.40.1 that we were using for some reason, resulting in a 404 on fetch: https://gitlab.com/graphviz/graphviz/commit/67cd2e5121379a38e0801cc05cce5033f8a2a609

This just switches to the git revision the tag pointed to (or I assume it did -- the hash is the same so seems safe enough).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @yegortimoshenko

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68099
base-commit: 3dd112c97e242d9ae7910178e1e1c62febfb6819
