From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qmapshack: 1.13.1 -> 1.13.2
Date: Thu, 12 Sep 2019 19:22:22 +0000
Message-ID: <68609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68609
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Changelog](https://bitbucket.org/maproom/qmapshack/src/default/changelog.txt):

> * Advanced Filtering System
> * Skip saving of geo search
> * "Clone Waypoint and Move Clone" does not Respect Chosen Units
> * Printing Preview
> * BRouter segments download error
> * Screen overflow German localisation on a Notebook with 1.600 x 900 pixel
> * Tab order in Filter Cycle dialog is confused
> * BRouter setup issue (Windows)
> * Add: Computation of "Energy Use Cycling" (consumption) for cycling tours

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/534cddlvbk5bg12krlxp8nyzg9sajsgq-qmapshack-1.13.1
/nix/store/534cddlvbk5bg12krlxp8nyzg9sajsgq-qmapshack-1.13.1	   1.1G
$ nix path-info -Sh /nix/store/j8z36xkvk937mshfr8nq52i1c60p41qy-qmapshack-1.13.2
/nix/store/j8z36xkvk937mshfr8nq52i1c60p41qy-qmapshack-1.13.2	   1.0G
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68609
base-commit: 0cd88820b3f68129fda7f5207fbbc0cda7ce0684
