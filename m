From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libextractor: 1.3 -> 1.4
Date: Sun, 23 Jul 2017 18:01:02 +0000
Message-ID: <27591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27591
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

exiv2 was upgraded to 0.26 a week ago by c2e9f45df2387c4b809793c77639ec209b53efb9.

libextractor 1.3 is incompatible with exiv2 0.26 so this broke the build (see http://hydra.nixos.org/build/56507915) but libextractor 1.4 adds compatibility.

###### Things done

Please check what applies. Note that these are not hard requirements but mereley serve as information for reviewers.

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27591
base-commit: 407acb80fc0890e62597e170cc00d9e873e37e34
