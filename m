From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] corerad: 0.1.4 -> 0.1.8
Date: Thu, 16 Jan 2020 20:51:37 +0000
Message-ID: <77848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77848
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Latest alpha release of CoreRAD which better handles network link state changes.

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

Built locally and verified working binary:
```
[matt@routnerr-2:~/src/nixpkgs]$ nix-build -A corerad                                                                                                                    
these derivations will be built:
  /nix/store/yyp7mr1f6m1xax2ws6lmipz79rsc4r9v-corerad-0.1.8.drv
building '/nix/store/yyp7mr1f6m1xax2ws6lmipz79rsc4r9v-corerad-0.1.8.drv'...                                                                                                       
[...]
[matt@routnerr-2:~/src/nixpkgs]$ ./result/bin/corerad -init

[matt@routnerr-2:~/src/nixpkgs]$ ./result/bin/corerad
2020/01/16 15:45:03 CoreRAD v0.1.8 (ALPHA) starting with configuration file "corerad.toml"
2020/01/16 15:45:03 eth0: send advertisements is false, skipping initialization
2020/01/16 15:45:03 starting HTTP debug listener on "localhost:9430": prometheus: false, pprof: false

^C2020/01/16 15:45:14 received interrupt, shutting down
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77848
base-commit: 5089214a3dfaf8dc5b0ec3875ce676a231c30f29
