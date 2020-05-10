From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] corerad: 0.2.3 -> 0.2.4
Date: Sun, 10 May 2020 18:05:29 +0000
Message-ID: <87520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87520
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New beta release of CoreRAD.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Built and tested on NixOS:
```
[matt@servnerr-3:~/src/nixpkgs]$ nix-build -A corerad                                          
these derivations will be built:                                                               
  /nix/store/z7jphn53xw83a4bdkpbw1jzyys6j0x9x-corerad-0.2.4.drv                                
building '/nix/store/z7jphn53xw83a4bdkpbw1jzyys6j0x9x-corerad-0.2.4.drv'... 
...
[matt@servnerr-3:~/src/nixpkgs]$ ./result/bin/corerad -h
CoreRAD v0.2.4 BETA (2020-05-10)
flags:
  -c string
        path to configuration file (default "corerad.toml")
  -init
        write out a default configuration file to "corerad.toml" and exit
```
/cc @jonringer @danderson @dominikh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87520
base-commit: 99847a4e9dc466ca51954dcf881aac8dd5f4df77
