From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Cleanup of dead packages after Gna.org closure
Date: Sun, 18 Nov 2018 18:26:38 +0000
Message-ID: <50614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50614
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gna.org forge has been closed for a while now. See [archived announce](https://web.archive.org/web/20170505010209/https://mail.gna.org/public/project/2016-11/msg00001.html).
I've updated packages that move elsewhere in the last few months, now comes the time to remove the ones that disappeared along with the forge.

* `blackshades-elite` cc @viric
* `smbldap-tools` legacy, Samba3-only
* `remember` is now a mode of base emacs so was irrelevant as an external plugin anyway
* `poker-eval` cc @Zert and its Haskell bindings
* `bins` no homepage / no source repo / no maintainers
* `pdfshuffler` ~~was just marked broken and not removed since its SF.net repo may still be alive~~  @Mic92  removed too

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50614
base-commit: 371a5656ad557363e7ef5e4738a3742d8e68b6e3
