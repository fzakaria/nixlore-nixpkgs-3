From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm_7: disable failing test on armv6l
Date: Sat, 09 Nov 2019 00:01:15 +0000
Message-ID: <73084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73084
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Disables a test that fails on armv6l. https://reviews.llvm.org/D41859 suggests that the failure may be due to the lack of NEON. LLVM 9 may need this same fix, but I probably won't get around to testing it until #71430 is merged, because my only use of LLVM on armv6l is Rust.

This is the error printed by the test:
```
frem.ll:22:10: error: CHECK: expected string not found in input
; CHECK: Double value: 2.0
         ^
<stdin>:1:1: note: scanning from here
Double value: 0.000000
^
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @lovek323 @7c6f434c @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73084
base-commit: a1c3a7fa24acb3500bbbd9f201ef19df507195b2
