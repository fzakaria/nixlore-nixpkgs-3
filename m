From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] corerad: 0.2.1 -> 0.2.2
Date: Wed, 04 Mar 2020 00:41:33 +0000
Message-ID: <81665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81665
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New beta release of CoreRAD, which also supports linking in the current version and tag timestamp.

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
  /nix/store/71axxsdxc3jqiz9bh87pa3i5p9c12qhd-corerad-0.2.2.drv
building '/nix/store/71axxsdxc3jqiz9bh87pa3i5p9c12qhd-corerad-0.2.2.drv'...
[...]

[matt@routnerr-2:~/src/nixpkgs]$ ./result/bin/corerad -h
CoreRAD v0.2.2 BETA (2020-03-03)
flags:
  -c string
        path to configuration file (default "corerad.toml")
  -init
        write out a default configuration file to "corerad.toml" and exit

[matt@routnerr-2:~/src/nixpkgs]$ ./result/bin/corerad -init

[matt@routnerr-2:~/src/nixpkgs]$ ./result/bin/corerad
2020/03/03 19:22:16 CoreRAD v0.2.2 BETA (2020-03-03) starting with configuration file "corerad.toml"
2020/03/03 19:22:16 eth0: advertise is false, skipping initialization
2020/03/03 19:22:16 starting HTTP debug listener on "localhost:9430": prometheus: false, pprof: false
^C2020/03/03 19:22:18 received interrupt, shutting down
```
The latest git tag's timestamp is hardcoded at the moment, but it uses the git tag's timestamp:
```
$ git log -1 --format=%ct v0.2.2
1583280117
```
I haven't found an easy way to incorporate the above shell command into the package build, but would appreciate suggestions!

/cc @jonringer @kalbasit @danderson

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81665
base-commit: b7a94c332a464ffb515940d4cc44ed7fd9b3689c
