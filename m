From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual: Error: unresolved olink: targetdoc/targetptr = 'manual/module-taskserver'.
Date: Sat, 30 Apr 2016 14:32:28 +0000
Message-ID: <15108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15108
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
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
```
Problem seems to be here:
``` grep
nixos/modules/services/misc/taskserver/default.nix:197:          <olink targetdoc="manual" targetptr="module-taskserver"/>.
nixos/modules/services/misc/taskserver/doc.xml:4:    xml:id="module-taskserver">
```
## Technical details
- System: 16.09.git.32b7b00M (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09.git.cf34a7b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15108
