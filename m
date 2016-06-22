From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] samsung-UnifiedLinuxDriver: fix multi-output cups
Date: Wed, 22 Jun 2016 12:57:16 +0000
Message-ID: <16421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16421
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

multi-output cups broke dynamic linking of filters (e.g. `lib/cups/filter/rastertosamsungspl`) in samsung-UnifiedLinuxDriver throwing errors in cups´ log:
`Samsung: error while loading shared libraries: libcups.so.2: cannot open shared object file: No such file or directory`
##### Things done

We Adress the issue by having patchelf set the binaries rpath to contain `${cups.out}/lib` instead of `${cups}/lib` so `libcups.so.2` can be found
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
  
  Breaks due to `pkgs/servers/nosql/apache-jena/fuseki-binary.nix`:
  `error: while evaluating ‘callPackageWith’ at lib/customisation.nix:93:35, called from pkgs/top-level/all-packages.nix:9875:24:
  while evaluating ‘makeOverridable’ at lib/customisation.nix:54:24, called from lib/customisation.nix:97:8:
  syntax error, unexpected $undefined, at pkgs/servers/nosql/apache-jena/fuseki-binary.nix:27:45`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
  - [X] Tested execution of `lib/cups/filter/rastertosamsungspl`
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16421
base-commit: 79d2fc198e22c4c1f05b10c09a75ca16144cb6fc
