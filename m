From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] R modules h5 and rhdf5
Date: Tue, 27 Sep 2016 21:14:52 +0000
Message-ID: <19017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19017
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Fix the R modules h5 and rhdf5.
- Fix modules that were marked broken due to depending on rhdf5.
  (Except for DOQTL, DmelSGI, and GSCA, which I didn't test because they require large downloads)
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
###### Note

It seems that _multiple outputs_ broke a number of the R modules. There are probably more that e.g. depend on `zlib` and need to be changed to depend on `zlib.dev`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19017
base-commit: f93c28ca6989f2005300e0a149d9fb2e411cfa13
