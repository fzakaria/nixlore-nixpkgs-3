From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] android-studio: Fixed Flutter "TLS Error" on flutter pub get
Date: Mon, 04 Nov 2019 14:13:26 +0000
Message-ID: <72777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72777
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes Flutter SDK failing on flutter pub, due to missing certificates.
Flutter does not check /etc/ssl, and can only find them in /etc/pki.

###### Motivation for this change
Flutter is a popular framework, and it would be great for it to work on NixOS.

###### Things done
Symlinked /etc/ssl/certs to /etc/pki/tls/certs.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72777
base-commit: ac3b7b4868cd34f7d896a51981b0fd81e0c46b6c
