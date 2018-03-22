From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gnumake3: remove
Date: Thu, 22 Mar 2018 20:56:34 +0000
Message-ID: <37658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It won't build any more after glibc 2.27 update - https://hydra.nixos.org/build/71662181 (the update is in staging only ATM). Rather than trying to patch make itself I tried building everything that depends on it with the default one and all of them succeeded (`coq_8_3` needed a small patch to its `configure` script, I also got rid of redundant parts of the existing patch).
As it's more of a clean up that doesn't directly depend on anything in staging I'm opening this against master. Please let me know if it should go into staging instead.

/cc maintainers of affected packages @jwiegley @roconnor @vbgl @bjornfor

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

**EDIT**: build got fixed in https://github.com/NixOS/nixpkgs/commit/492ca7be2b33ded0108a94a9e8b06e7f2d0590ed, leaving this open in case we still want to get rid of it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37658
base-commit: 99a8c45bdde5c59f5a7a7b7d57813f20fbb70a92
