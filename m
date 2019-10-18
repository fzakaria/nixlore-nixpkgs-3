From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openconnect: Add darwin support
Date: Fri, 18 Oct 2019 09:15:52 +0000
Message-ID: <71318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71318
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
So far the derivation had no Darwin support. The build was failing on darwin because yubikey needs the PCSC framework dependency so I added it. I also upgraded to the latest `vpnc-script` as recommended on the openconnect homepage (see: https://www.infradead.org/openconnect/platforms.html) because with the old `vpnc-script` openconnect did not work properly. Lastly, I moved all dependencies which are not used at runtime from propagatedBuildInputs to buildInputs (Please correct me if that is wrong).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Things to do

Would be nice if someone could test it on NixOS and linux (Maybe @trobert in combination with your pkcs11 support).

###### Notify maintainers

cc @pradeepchhetri

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71318
base-commit: f702ae151685e0b29f73e71dfbf8fcdcb7d903b0
