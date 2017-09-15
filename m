From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix coturn to also come properly up if dhcpcd is used.
Date: Fri, 15 Sep 2017 10:15:09 +0000
Message-ID: <29415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29415
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#Without dhpcpd.service in after, coturn will fail to listen on addresses that
come up with dhcpcd.

###### Motivation for this change
coturn won't come up correctly if ip addresses are set dynamically.

###### Things done

- [x] Configured coturn in configuration.nix and ran nixos-rebuild test
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md). Not exactly, I forgot about the commit headline, I can fix that if needed.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29415
base-commit: 700b0945b1375a4f658d22aa5476ebe7a077246d
