From: "BenBals" <BenBals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udev rules to support U2F security keys
Date: Sat, 29 Dec 2018 13:28:10 +0000
Message-ID: <53036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53036
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Physical security keys like the YubiKey can greatly improve the security of software systems. U2F is an open standard supported by most major internet sites like GitHub, Twitter, Google and others. You can use the physical key just like a normal key. You need to insert it into your computer (most of the time in addition to your password) to login your accounts.

On Linux udev rules are needed to support U2F security keys. Yubico, the makers of the YubiKey, maintain a rules file that supports a number of security keys, namely the following:
Yubikey, Happlink Security Key, HyperSecu HyperFIDO, Feitian ePass FIDO, JaCarta U2F, U2F Zero, VASCO SecureClick, Bluink Key, Thetis Key, Nitrokey FIDO U2F and the Google Titan U2F.

###### Things done
This package gives nixos users a simple way to install the rules file needed for their security key. All one has to to is add it to the udev packages in the nix configuration:
```nix
services.udev.packages = [ pkgs.u2f-udev-rules ];
```
I have tested this package with the YubiKey 5C and I have verified that the rules file is placed in the [correct location](https://support.yubico.com/support/solutions/articles/15000006449-using-your-u2f-yubikey-with-linux), so it should work like the normal place-the-file-here install on other distros.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53036
base-commit: b783cc72275cc273a7d6fb595b8d341d81f39be6
