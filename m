From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustPackage: preserve output from cargo-vendor
Date: Wed, 06 Jun 2018 01:25:56 +0000
Message-ID: <41519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41519
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Dependencies specified as git repos are not working due to missing output in .cargo/config. This patch saves the output in fetchcargo and includes parts of it in the one regenerated in buildRustPackage. Note that the temporary cargo-config file must be removed prior to executing cargo update.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I've setup a repository to demonstrate the working configuration: https://github.com/jbboehr/nix-fetch-cargo-update

I believe this implementation is a bit brittle. A "perfect" implementation would probably use a toml parser to remove or replace the relevant sections in `.cargo/config`.

I tried running `nix-shell -p nox --run "nox-review wip"` but it crashed, maybe it affects too many packages?

Fixes #41518

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41519
base-commit: 91f7876f6a15817f58ccfc8b87eb695d6b742752
