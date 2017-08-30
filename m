From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cc-wrapper: Remove deprecated parameters
Date: Wed, 30 Aug 2017 22:12:56 +0000
Message-ID: <28770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28770
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

 - `NIX_CC_WRAPPER_START_HOOK`
 - `NIX_CC_WRAPPER_EXEC_HOOK`
 - `NIX_LD_WRAPPER_START_HOOK`
 - `NIX_LD_WRAPPER_EXEC_HOOK`
 - `NIX_LDFLAGS_HARDEN`

None of these are no longer used by anything, anymore.

###### Things done

@edolstra signed off on the concept of the hook dead code removal.  @fpletz agreed with the hardening dead code removal.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s) --- N.B. I haven't kicked off any yet, but it's just removing dead code
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28770
base-commit: 095af3e63b26e4984c95de7d8a495503e6bfa605
