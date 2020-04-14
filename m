From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] corerad: 0.2.2 -> 0.2.3
Date: Tue, 14 Apr 2020 16:50:10 +0000
Message-ID: <85236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85236
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New beta release of CoreRAD.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
[matt@routnerr-2:~/src/nixpkgs]$ nix-build -A corerad
these derivations will be built: 
  /nix/store/3051m551fmdhyfcziqd0idp5qn6z2gnh-corerad-0.2.3.drv
building '/nix/store/3051m551fmdhyfcziqd0idp5qn6z2gnh-corerad-0.2.3.drv'...
unpacking sources                                                                        
unpacking source archive /nix/store/sh1pnvwd3n4ani5kiy39n8aaaiih7rxw-source
[...]

[matt@routnerr-2:~/src/nixpkgs]$ ./result/bin/corerad -h
CoreRAD v0.2.3 BETA (2020-04-14)                                                         
flags:                                                                                   
  -c string                                                                              
        path to configuration file (default "corerad.toml")
  -init                                                                                  
        write out a default configuration file to "corerad.toml" and exit  
```
New timestamp magic number obtained from git log:
```
✔ ~/src/github.com/mdlayher/corerad [master|✔] 
12:50 $ git log -1 --format=%ct v0.2.3
1586881022
```
/cc @jonringer @danderson

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85236
base-commit: 1ad005458f4de1d194bea97c431c36e758c2fee4
