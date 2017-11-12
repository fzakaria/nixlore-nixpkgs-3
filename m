From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gixy: init at 0.1.8
Date: Sun, 12 Nov 2017 22:12:53 +0000
Message-ID: <31574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gixy is a nginx static configuration analyzer.

###### Things done
- also updated pythonPackages.ConfigArgParse to the most recent version (0.9.3 -> 0.12.0), as [gixy depends on at least v0.11.0](https://github.com/yandex/gixy/blob/020f6b08e8fa9711c4a0b28ca48588c6ec3f36f9/requirements.txt#L6)
- added myself as maintainer
- bumped certbot as the ConfigArgParse update broke the current version
- bumped simp_le to the latest version (0.2.0 -> 0.6.0) as well because it depended on `acme<0.12,>=0.11`, which changed to 0.12 [with the certbot update](https://github.com/NixOS/nixpkgs/blob/a5d75f0f18a0af23fe6b01fc971fe2db39db151d/pkgs/development/python-modules/acme/default.nix#L6) above
- as requested I moved ConfigArgParse to `development/python-modules` and gixy to `tools/admin`

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested [`acme`] via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31574
base-commit: fccc81a6712f3499454853b880e30a9db306669f
