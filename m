From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] peco: fix incorrect termbox-go rev in deps.nix
Date: Fri, 26 Apr 2019 19:07:09 +0000
Message-ID: <60281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60281
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peco 0.5.3 included an update to the `termbox-go` dependency to fix a bug, this change did not make it into `deps.nix`.

See:

 - peco/peco#446
 - peco/peco#447
 - nsf/termbox-go#185

###### Motivation for this change

Peco 0.5.3 is currently broken for me on 19.03 due to garbled text, see the linked issues above for an example.

Also see the [`glide.lock`](https://github.com/peco/peco/blob/814932819adaed444cdfd32747de7047329f573f/glide.lock) for Peco 0.5.3 to see the mismatch.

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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60281
base-commit: 58c473985c14801d4c3cf36fa8d2b3ef9020b709
