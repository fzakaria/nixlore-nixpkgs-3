From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/ceph: Rename old ceph test and add new multi-node test
Date: Sun, 27 Oct 2019 14:05:16 +0000
Message-ID: <72094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72094
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the old ceph test to ceph-single-node and add a new test
ceph-multi-node. The ceph-single-node represents a dev cluster whereas
ceph-multi-node is closer to a prod cluster.

###### Motivation for this change

I created a test that better emulates an actual cluster, with different nodes for different daemons and renamed the old test to "single-node". The single-node test more reflects how a dev cluster would be setup, with everything on one machine and to get better coverage for changes to the ceph package, the multi node tests separates mon from osd daemons completely.

A bunch of python packages seems to be broken in master, so I couldn't test with nix-review WIP (I had to change version of python-modules/cheroot from 6.5.8 (master) to 6.5.6 (19.09) to get the test to run at all).

I thought we could maybe use this pull request to get a few more tests for ceph, not just the multi-node one. For example, doing a single-node test that uses ceph-volume to provision the OSD daemons might be warranted.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @srhb @johanot @lejonet

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72094
base-commit: aa06cb3782de8ca81b00721a610bf181d50fdae8
