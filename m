From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unison: 2.48.3 -> 2.48.4
Date: Sat, 23 Jul 2016 16:44:46 +0000
Message-ID: <17209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17209
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New version available

_Hint_: One should declare/use ocaml 4.02 to compile it to be compatible with most other
distributions as ocaml's object serializer format changed with 4.01->4.02.
More information: https://bugs.archlinux.org/task/43241

This can be achieved by setting this option in your `.nixpkgs/config.nix`

```
{
  packageOverrides = pkgs: rec {
    unison = pkgs.unison.override {
      ocaml = pkgs.ocaml_4_02;
    };
  };
}
```
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Signed-off-by: Maximilian Güntner code@maschinenpsychologe.de

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17209
base-commit: a7e50112c68ce7c81fde1d1a7d97272741f73d0d
