From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] boot.kernel.features: add nixos option for setting kernel features
Date: Fri, 09 Feb 2018 22:41:14 +0000
Message-ID: <34791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34791
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The motivation is submitted in the form of additional commits on this PR:
- provide options for installing `systemtap` and `criu`; both profit from / require custom kernel config
- optionally enabling `CONFIG_DEBUG_INFO`, for use with systemtap
- optionally enabling `CONFIG_CHECKPOINT_RESTORE`, which is required by `criu`

###### Review requested

- Is it done the right way?
- What about the section re-enabling flags, that, for some reason, got disabled by `CONFIG_EXPERT` (`EXPERT` is needed for `CHECKPOINT_RESTORE`) https://github.com/NixOS/nixpkgs/pull/34791/commits/d86f2529529f27f19d72e85830748c4a62e9b937#diff-ad3f665c58e343da48fc9981dde5afaeR690

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34791
base-commit: 77fead018146843ae8dce908af0c6d9404c8c87e
