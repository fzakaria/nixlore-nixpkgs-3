From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] php: add hydra builds for PHP 7.0 and 5.5
Date: Wed, 08 Jun 2016 09:15:48 +0000
Message-ID: <16065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16065
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

PHP 7.0 and 5.5 are not built on hydra and so don't have binary substitutes ([7.0](http://hydra.nixos.org/search?query=php70) [5.5](http://hydra.nixos.org/search?query=php55))

I suppose that `inherit` alone is too lazy and don't get the inherited packages evaluated by Hydra. 
This is using the same approach ruby does, adding explicit keys for inherited packages.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16065
base-commit: 1048d3ddd3fdd8e34643d6b58c95409e9e72fc46
