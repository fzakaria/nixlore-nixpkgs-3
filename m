From: "vipo" <vipo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] epson-escpr: 1.6.8 -> 1.6.12
Date: Mon, 27 Feb 2017 19:28:22 +0000
Message-ID: <23249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23249
X-GitHub-Login: vipo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Driver version update + Improve documentation (how to setup a wireless Epson printer).

###### Things done

Tested by switching to new configuration and actually printing a CUPS test page on my new L386 printer which was not (officially) supported by previous version of this driver.  

Configuration used (and possibly affected):
services.printing = {
    enable = true;
    drivers = [ pkgs.epson-escpr ];
  };

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23249
base-commit: b7d15edd9e9766612087a112e762b6abb0387b63
