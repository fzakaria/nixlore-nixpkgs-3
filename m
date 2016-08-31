From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zerotierone: make package configurable
Date: Wed, 31 Aug 2016 10:42:43 +0000
Message-ID: <18152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18152
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The default zerotierone package doesn't build with the ZT_ENABLE_NETWORK_CONTROLLER flag (that flag allows a zerotierone node to act as a ZT Network Host) that I needed.

With this change, I can use the built-in service with a package containing the ZT network controller feature by doing

```
services.zerotierone.package = pkgs.stdenv.lib.overrideDerivation pkgs.zerotierone (oldAttrs: {
  preBuild = ''
    buildFlagsArray=(ZT_ENABLE_NETWORK_CONTROLLER="1" CXXFLAGS="-fPIC -I${pkgs.sqlite.dev}/include -L${pkgs.sqlite.out}/lib")
  '';
  buildInputs = [pkgs.sqlite];
});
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18152
base-commit: 5d61c42d6bda6fea00d500894b534834c49275dc
