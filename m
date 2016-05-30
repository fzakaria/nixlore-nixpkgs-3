From: "k2nr" <k2nr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hub: fix incorrect hash
Date: Mon, 30 May 2016 12:16:10 +0000
Message-ID: <15830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15830
X-GitHub-Login: k2nr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm new to Nix so correct me if I misunderstand something. When I tried to install hub I got the below error:

```
output path ‘/nix/store/r5v6p7zh6av5y7m50vgb0ksqwh2psmiq-hub’ has r:sha256 hash ‘1vswkx4lm6x4s04453qkmv970gjn79ma39fmdg8mnzy7lh2swws6’ when ‘0iwpy50jvb8w3nn6q857j9c3k7bp17azj8yc5brh04dpkyfysm02’ was expected
cannot build derivation ‘/nix/store/wgnqdzxv2lp2rr94s7n2d6jxbmhnr69a-hub-2.2.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wgnqdzxv2lp2rr94s7n2d6jxbmhnr69a-hub-2.2.3.drv’ failed
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15830
base-commit: dee13c7fd4fadacc9c95a4d984e0ca97da9e3d1b
