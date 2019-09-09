From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hadoop: fixing builds
Date: Mon, 09 Sep 2019 18:26:16 +0000
Message-ID: <68370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68370
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some annotation processing depends on tools.jar, which is usually
shipped with JDKs. Because we symlink JRE into the JDK, a traversal
from the JRE back to the JDK becomes impossible, so some assumptions
of relative paths break.

For ZHF: https://github.com/NixOS/nixpkgs/issues/68361

* Tested successful build for 2.7, 3.0 and 3.1.
* Tested brief execution of some of the resulting binaries (wrapping scripts calling into the jars), but not actually run any daemons

Overall, the impact of this change should only be visible during the build and have no further consequences.

Some logs of recently failed builds:

https://hydra.nixos.org/build/100037784/nixlog/1 (2.7)
https://hydra.nixos.org/build/100064140/nixlog/1 (2.8)
https://hydra.nixos.org/build/100022159/nixlog/2 (2.9)
https://hydra.nixos.org/build/100055839/nixlog/1 (3.0)
https://hydra.nixos.org/build/100059593/nixlog/1 (3.1)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @volth
cc @NixOS/backports

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68370
base-commit: e987e3fef9b4538d72f3e7704db15fecb66a5faf
