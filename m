From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webkitgtk: fix non-deterministic build failure
Date: Tue, 03 Apr 2018 09:55:04 +0000
Message-ID: <38375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38375
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The build sometimes fails, due to some necessary header files being generated too late. Building with `--cores 1` seems to always trigger the issue. See upstream bug: https://bugs.webkit.org/show_bug.cgi?id=183788

This is a stopgap which simply generates the header files before compilation starts (at `postConfigure`) and should be removed when the problem is fixed upstream. It might not be ideal, but seems far better than having `webkitgtk` hold up `nixos-unstable`, and in the best case causing manual labor restarting hydra jobs.

fixes  #37878

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38375
base-commit: 39424cfe0d93f3d7e675a4a68be7a90e425fa3a0
