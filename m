From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-pdf-tools-0.80 fails to build
Date: Wed, 13 Jun 2018 08:34:05 +0000
Message-ID: <41916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41916
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm using `(emacsPackagesNgGen emacs).emacsWithPackages (epkgs: [epkgs.pdf-tools])`. This fails to build currently because:

```
poppler-hack.cc: In function 'void xpoppler_annot_set_rectangle(PopplerAnnot*, PopplerRectangle*)':
poppler-hack.cc:88:49: error: invalid conversion from 'const GooString*' to 'GooString*' [-fpermissive]
     GooString *state = a->annot->getAppearState ();
                        ~~~~~~~~~~~~~~~~~~~~~~~~~^~
poppler-hack.cc: In function 'gchar* xpoppler_annot_markup_get_created(PopplerAnnotMarkup*)':
poppler-hack.cc:108:27: error: invalid conversion from 'const GooString*' to 'GooString*' [-fpermissive]
     text = annot->getDate ();
            ~~~~~~~~~~~~~~~^~
make[2]: *** [Makefile:556: epdfinfo-poppler-hack.o] Error 1
make[2]: Leaving directory '/build/source/server'
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.09pre140958.696c6bed4e8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(philipp): `"nixpkgs-18.09pre140731.c29d2fde74d"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/philipp/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41916
