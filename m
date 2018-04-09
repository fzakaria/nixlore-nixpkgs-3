From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/less: add configFile option
Date: Mon, 09 Apr 2018 02:44:49 +0000
Message-ID: <38629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38629
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose the path to a lesskey file as a module option.

###### Motivation for this change

This makes it possible to maintain a single lesskey file, used for both NixOS and non-nix systems. An example of how this can be done follows.

1. Write a derivation that fetches lesskey from a known location:
``` nix
{ stdenv, fetchgit }:
stdenv.mkDerivation {
  name = "foo";
  src = fetchgit { .. };
  phases = [ "unpackPhase" "installPhase" ];
  installPhase = "mkdir -p $out && cp $src/lesskey $out/lesskey";
}
```
2. Set `configFile` option to the corresponding path:
```
programs.less = {
  enable = true;
  configFile = "${pkgs.foo}/lesskey";
};
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38629
base-commit: 15ab41c026a664bf30dcb047d7ab37f207ca5152
