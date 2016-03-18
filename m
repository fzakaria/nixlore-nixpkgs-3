From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libav: support Darwin & install docs/manpages
Date: Fri, 18 Mar 2016 07:49:54 +0000
Message-ID: <14005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14005
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
  _This...didn't work for me. I got an "Operation not permitted" before any other output, but no other context._
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
  _I tried, but it took a long time and then failed building chromaprint. Not sure if it succeeded before, but TBH my laptop is almost out of juice._
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
#### Why
##### darwin support

Looks like `$CC` defaults to gcc, which isn't in the darwin stdenv. Fixed that, so now it builds and runs for me on darwin.
##### extra tools

There are some auxiliary tools in libav like `qt-faststart` and `aviocat` which aren't compiled or installed by default. Here's the full list:

```
aviocat
cws2fws
graph2dot
ismindex
patcheck
pktdumper
probetest
qt-faststart
trasher
```

Not including the main `avconv` and `avprobe` executables. I wasn't sure if these new tools should go in a separate output or not. It looks like there's already an output named 'tools', but which only has `avplay` so that the main derivation doesn't keep the SDL dep. 
##### install the manpages

Also, docs/manuals I guess aren't built by default? It looks like they should be in `./configure --help`, but they didn't get installed for me unless I included the `install-doc` and `install-man` targets.

---

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14005
base-commit: 1bf6628ee52f98b4abd85245ab245bbeec0ce55e
