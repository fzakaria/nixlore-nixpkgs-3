From: "takikawa" <takikawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] racket: use --enable-useprefix configure flag.
Date: Thu, 16 Apr 2020 17:00:55 +0000
Message-ID: <85385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85385
X-GitHub-Login: takikawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has a workaround for a regression in upstream Racket packaging, the upstream bug tracking this is here:

  https://github.com/racket/racket/issues/3046

Some relevant discussion of this issue can be found here:

  https://discourse.nixos.org/t/racket-does-not-find-documentation-after-update/6712/6

###### Motivation for this change

The upstream regression causes install locations in the package to be inconsistent with expectations (e.g., docs).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85385
base-commit: 8262ecd369c40be522ba31d9da6306006010fbf1
