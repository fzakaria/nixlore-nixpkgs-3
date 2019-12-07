From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fonts: provide opentype files for X11 bitmap fonts
Date: Sat, 07 Dec 2019 17:01:10 +0000
Message-ID: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 23edc9cf14d3a7c427abfb69fe8b542ed5bf0365 bitmap fonts in PCF and BDF format stopped working in applications using pango as a backend (gtk apps for example). 

Bitmap fonts packaged in nixpkgs should be updated to provide OTB (OpenType Bitmap) fonts. If unsupported upstream the `xorg.fonttofsnt` tool may be used to generate them.

Possibly affected packages:

- [x] `clearlyU` (#79638)
- [x] `creep` (#79641)
- [x] `dina` (#79664)
- [x] `dina-pcf`  (#79664)
- [x] `envypn-font` (#79666)
- [x] `gohufont` (#75163)
- [x] ~`powerline-fonts`~ (already provides OTF and TTF)
- [x] `profont` (#79756)
- [ ] `proggyfonts` (no upstream support or good results with ff or fonttosfnt)
- [x] `siji` (#80220)
- [x] `spleen` (#79671)
- [x] `tamsyn` (#80228)
- [x] `terminus_font` (#80261)
- [x] `tewi` (#80270)
- [x] `ucs-fonts` (#80366)
- [x] `unifont` (#80322)
- [x] `uni-vga` (#80326)
- [x] ~`unscii` (already provides OTF and TTF)~
- [x] `uw-ttyp0` (#79633)


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - 'clearlyU'
  - 'creep'
  - 'dina'
  - 'dina-pcf'
  - 'envypn-font'
  - 'gohufont'
  - 'powerline-fonts'
  - 'profont'
  - 'proggyfonts'
  - 'siji'
  - 'spleen'
  - 'tamsyn'
  - 'terminus_font'
  - 'tewi'
  - 'ucs-fonts'
  - 'unifont'
  - 'uni-vga'
  - 'unscii'
  - 'uw-ttyp0'

# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75160
