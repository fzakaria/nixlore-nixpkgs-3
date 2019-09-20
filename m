From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Fri, 20 Sep 2019 23:50:22 +0000
Message-ID: <69175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Cool p2p thingy.
This is WIP for the moment however, having issues with libcap and this, and can't find any documentation related to this for nix. It does build and execute, just permission issues.
```
[100%] Built target testAll
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2/bin/lokinet
-- Installing: /nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2/bin/lokinet-rcutil
-- Installing: /nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2/bin/lokinet-bootstrap
unable to set CAP_SETFCAP effective capability: Operation not permitted
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2
shrinking /nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2/bin/lokinet
shrinking /nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2/bin/lokinet-rcutil
strip is /nix/store/cl1i6bfqnx48ipakj4px7pb1babzs23j-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2/bin
patching script interpreter paths in /nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2
/nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2/bin/lokinet-bootstrap: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23/bin/bash"
checking for references to /build/ in /nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2...
/nix/store/6ad8i69sygqwsqi2yfyk8im0v3qmyij2-lokinet-0.5.2
```
`unable to set CAP_SETFCAP effective capability: Operation not permitted`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69175
base-commit: a322b32e9d74fb476944ff6cfb55833dc69cfaaa
