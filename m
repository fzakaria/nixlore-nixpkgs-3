From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.hsexif: unbroken
Date: Thu, 09 Apr 2020 07:42:39 +0000
Message-ID: <84782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84782
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[`hsexif-0.6.1.8`](https://github.com/emmanueltouzery/hsexif/releases/tag/v0.6.1.8) works with LTS-15 (`time` bounds relaxed).
```
$ nix-build -A haskellPackages.hsexif --arg config '{allowBroken = true;}'
/nix/store/mqmgixqi92s9809f9v8l2fq4j12pppjj-hsexif-0.6.1.8
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@cdepillabout

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84782
base-commit: fcd35efd93787cee1758a9edd581970d8dda7e21
