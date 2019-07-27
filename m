From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ceph: 12.2.7 -> 14.2.1
Date: Sat, 27 Jul 2019 13:27:39 +0000
Message-ID: <65470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65470
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Make ceph up-to-date and not broken.
This PR probably has a better chance of being merged before 19.09 than #49866.
It includes all commits from #49866 , plus:

- 13.2.2 -> 14.2.1 upgrade
- python2 -> python3
- more cherrypy version check patching
- more pythonpath hardcoding
- use of in-tree rocksdb, since ceph 14 is not compatible with rockdb 6, introduced here:
https://github.com/NixOS/nixpkgs/commit/b54b5f9ad88b5138e4e4ca4a49cbd2d89559e897

**Result:**
It has been rebased with master, and It builds! :tada:

**Dashboard:**
Not included yet. Working on it. That's the WIP part. If we decide not to include that, we can probably skip all the cherrypy patches.

**Testing:**
Real-life testing has been performed with 14.2.1 already.
The use of in-tree rocksdb however has not.
Will deploy this addition to my own ceph environment soon.

A bunch of squashing is probably also needed before merging.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65470
base-commit: ce37819c8b536ab8dd7bd8fea507913d52aeb97d
