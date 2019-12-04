From: "lavoiesl" <lavoiesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phantomjs2: Fix compilation when using clang60
Date: Wed, 04 Dec 2019 12:43:29 +0000
Message-ID: <74979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74979
X-GitHub-Login: lavoiesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes:
```
webpage.cpp:80:89: error: invalid suffix on literal; C++11 requires a space between litend identifier [-Wreserved-user-defined-literal]
```

Fix taken from: https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=228223

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @volth 
cc @lukeadams 
cc @bkchr 
cc @globin 
cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74979
base-commit: 9c6ceb58f5eaf0ddff0ad746f818400d2bfd8231
