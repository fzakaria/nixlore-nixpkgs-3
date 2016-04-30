From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Manual: rephrase definition for indented strings
Date: Sat, 30 Apr 2016 14:05:24 +0000
Message-ID: <15105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15105
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempt to fix #15086
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- [x] Tested with: `time nix-build /etc/nixos/nixpkgs/nixos/release.nix -A manual.x86_64-linux`
- [x] Tested in firefox to look as expected.

**EDIT:** Unrelated issue: https://github.com/NixOS/nixpkgs/issues/15108 therefore ignore the below:

I get these whether I leave or remove the `<link ... </link>` part:
```
$ time nix-build /etc/nixos/nixpkgs/nixos/release.nix -A manual.x86_64-linux
these derivations will be built:
  /nix/store/j1m5l6jaf3893l5azmd60bnd08i7z6mj-nixos-manual.drv
building path(s) ‘/nix/store/aswvb9imh7928inyp459l2qrppn8w2lq-nixos-manual’
manual.xml validates
warning: failed to load external entity "olinkdb.xml"
Olink error: could not open target database 'olinkdb.xml'.
Error: unresolved olink: targetdoc/targetptr = 'manual/module-taskserver'.
Writing options.html for appendix(ch-options)
Writing release-notes.html for appendix(ch-release-notes)
Writing index.html for book(book-nixos-manual)
/nix/store/aswvb9imh7928inyp459l2qrppn8w2lq-nixos-manual

real    0m26.107s
user    0m1.857s
sys 0m0.373s

z@vbox1 ~
$ time nix-build /etc/nixos/nixpkgs/nixos/release.nix -A manual.x86_64-linux
these derivations will be built:
  /nix/store/60fq62vnl30h0108vqwdz36k15njbkib-nixos-manual.drv
building path(s) ‘/nix/store/5zv5bbqjfr67gln909lb21rgdb0jahdc-nixos-manual’
manual.xml validates
warning: failed to load external entity "olinkdb.xml"
Olink error: could not open target database 'olinkdb.xml'.
Error: unresolved olink: targetdoc/targetptr = 'manual/module-taskserver'.
Writing options.html for appendix(ch-options)
Writing release-notes.html for appendix(ch-release-notes)
Writing index.html for book(book-nixos-manual)
/nix/store/5zv5bbqjfr67gln909lb21rgdb0jahdc-nixos-manual

real    0m28.712s
user    0m1.705s
sys 0m0.398s
```
**EDIT:**
``` grep
nixos/modules/services/misc/taskserver/default.nix:197:          <olink targetdoc="manual" targetptr="module-taskserver"/>.
nixos/modules/services/misc/taskserver/doc.xml:4:    xml:id="module-taskserver">
```
Closes #15102

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15105
base-commit: d2dcbd3c00cc55e71a7b816db51cb76dbd9ca16f
