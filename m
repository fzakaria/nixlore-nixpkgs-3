From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imagemagick cannot convert from pdf to png
Date: Thu, 23 Jun 2016 13:23:55 +0000
Message-ID: <16454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16454
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With `imagemagick` installed in the NixOS unstable, convertion from PDF to PNG (or other image formats) fails because `gs` cannot be found:
```
$ convert /tmp/a.pdf /tmp/b.png
convert: no images defined `/tmp/b.png' @ error/convert.c/ConvertImageCommand/3252.

$ locate -r bin/gs$
/nix/store/45iygd09ig723zczx4ys0mxr03sgfg4i-ghostscript-9.18/bin/gs
/nix/store/c0q1dq2ahhsig95a9c5gwis29rzwmzg3-cups-progs/bin/gs

$ export PATH=/nix/store/45iygd09ig723zczx4ys0mxr03sgfg4i-ghostscript-9.18/bin:$PATH

$ convert /tmp/a.pdf /tmp/b.png

$ ls /tmp/b.png
/tmp/b.png
```
Probably `imagemagick` needs a propagated runtime dependency on `ghostscript`.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  `16.09pre85639.453086a (Flounder)`
- Nix version: (run `nix-env --version`)
  `nix-env (Nix) 1.11.2`
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  `"16.09pre85639.453086a"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16454
