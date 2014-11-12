From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Relaxng error output from xmllint is useless
Date: Wed, 12 Nov 2014 18:28:33 +0000
Message-ID: <4966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4966
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example output:

```
$ nix-build -A manual pkgs/top-level/release.nix
these derivations will be built:
  /nix/store/4riykn8jv7mc5xwpb6rljspjax7zxl3b-nixpkgs-manual.drv
building path(s) ‘/nix/store/5fg5wy6gsz2sllkzyczzsfhbalipkr65-nixpkgs-manual’
building /nix/store/5fg5wy6gsz2sllkzyczzsfhbalipkr65-nixpkgs-manual
manual.xml:7: element para: Relax-NG validity error : Did not expect element para there
manual.xml:16: element section: Relax-NG validity error : Did not expect element section there
manual.xml:16: element section: Relax-NG validity error : Element chapter has extra content: section
manual.xml:4: element info: Relax-NG validity error : Element book has extra content: info
manual.xml fails to validate
builder for ‘/nix/store/4riykn8jv7mc5xwpb6rljspjax7zxl3b-nixpkgs-manual.drv’ failed with exit code 3
error: build of ‘/nix/store/4riykn8jv7mc5xwpb6rljspjax7zxl3b-nixpkgs-manual.drv’ failed
```

This happens when you mistype a tag name, place something in wrong part of the xml tree, etc.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4966
