From: "johannesloetzsch" <johannesloetzsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs_latest: 12.5.0 -> 12.11.1
Date: Wed, 02 Oct 2019 13:42:56 +0000
Message-ID: <70253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70253
X-GitHub-Login: johannesloetzsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libuv: 1.30.1 -> 1.32.0

###### Motivation for this change

nodejs_latest was really out of date

###### Things done

Upgraded `nodejs-12_x` and `libuv`.
Since [nodejs-12.9.0 at least libuv-1.31.0 is required](https://github.com/nodejs/node/releases/tag/v12.9.0).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @cillianderoiste @gilligan @cko @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70253
base-commit: f8a5999a4e9e9886c58685692da126ac4c96d499
