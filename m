From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sshd: add options for kexAlgorithms, ciphers and MACs
Date: Fri, 20 Apr 2018 11:52:48 +0000
Message-ID: <39232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39232
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
These settings were previously hardcoded in sshd's config. I noticed this because I needed to change them because of https://github.com/mssun/passforios/issues/153#issuecomment-362579253.

Edit: The other way of adding defaults (`config.services.sshd.kexAlgorithms = mkDefault [ ... ]`) doesn't seem appropriate here, because the default wouldn't be visible in the man page and doing `kexAlgorithms = [ ... ]` in your config would add to the default ones instead of overriding the default, which seems slightly dangerous for security. To add to the default ones with the current config you need to use `kexAlgorithms = options.services.sshd.kexAlgorithms.default ++ [ ... ]`

###### Things done
Testing in progress..

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39232
base-commit: 951d6a9f93f95b500f37d3c2dbb27f8b7dc512c3
