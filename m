From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Cscope cleanup
Date: Sat, 17 Sep 2016 01:47:59 +0000
Message-ID: <18684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18684
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

cscope was not compiling on a machine where emacs was not in the PATH. While investigating the problem, I saw the opportunity to cleanup the derivation.
###### Change details
- use buildInputs emacs, not system one
- do all emacs mode creation in postInstall
- make emacs support optional
- remove unused dependency on pkgconfig
- 15.8a -> 15.8b
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Potential problem on Hydra

I noted that Hydra was building the package [without problems](https://hydra.nixos.org/build/40617667/log) despite emacs being picked up in the PATH. Is that a problem on Hydra's configuration?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18684
base-commit: 83e611fcd1c81e2dc6b9b47818a2b24e58b47151
