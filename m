From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] infiniband-diags: init at 2.0.0
Date: Thu, 01 Mar 2018 03:37:11 +0000
Message-ID: <36152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36152
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tools for InfiniBand

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- N/A Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- N/A Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Executables tested (some quite minimally):

- [x] check_lft_balance.pl
- [x] dump_fts
- [x] dump_lfts.sh
- [x] dump_mfts.sh
- [x] ibaddr
- [x] ibcacheedit
- [x] ibccconfig
- [x] ibccquery
- [x] ibfindnodesusing.pl
- [x] ibhosts
- [x] ibidsverify.pl
- [x] iblinkinfo
- [x] ibnetdiscover
- [x] ibnodes
- [x] ibping
- [x] ibportstate
- [x] ibqueryerrors
- [x] ibroute
- [x] ibrouters
- [x] ibstat
- [x] ibstatus
- [x] ibswitches
- [x] ibsysstat
- [x] ibtracert
- [x] perfquery
- [x] saquery
- [x] sminfo
- [x] smpdump
- [x] smpquery
- [x] vendstat

I'm only just learning about these tools though, so testing is minimal at best...

@markuskowa I saw you packaged rdma-core. Do you happen to have IB hardware to test on?

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36152
base-commit: 76a01ad9d15e798fcf8e55adaa659c389a4c3fdf
