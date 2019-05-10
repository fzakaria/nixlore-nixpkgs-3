From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: 1.14.0 -> 1.15.0
Date: Fri, 10 May 2019 07:41:12 +0000
Message-ID: <61196.c491191661@nixpkgs.nixlore.dev>
In-Reply-To: <61196@nixpkgs.nixlore.dev>
References: <61196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61196#issuecomment-491191661
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame It's a multi-output derivation so you should get several "folders" in your nix store (mupdf-1.15.0-bin, mudpf-1.15.0-dev, etc...)

---
Result of `nix-review pr 61196` [1](https://github.com/Mic92/nix-review)

  2 package failed to build:
- k2pdfopt (cups_filters ,system_config_printer)
  - llpp (cups_filters ,system_config_printer)

  7 package were build:
- cups-filters (cups_filters ,system_config_printer)
  - jfbpdf (cups_filters ,system_config_printer)
  - jfbview (cups_filters ,system_config_printer)
  - mupdf (cups_filters ,system_config_printer)
  - splix (cups_filters ,system_config_printer)
  - system-config-printer (cups_filters ,system_config_printer)
  - zathura (cups_filters ,system_config_printer)

---
`llpp` failure is a regression. Excerpt of the build logs:
```
link.c -> link.o
./link.c:122:9: error: unknown type name 'fz_annot'
         fz_annot *annot;
         ^~~~~~~~
./link.c:128:5: error: unknown type name 'fz_annot'
     fz_annot *annot;
     ^~~~~~~~
./link.c: In function 'ensureannots':
./link.c:1983:5: error: unknown type name 'fz_annot'; did you mean 'pdf_annot'?
     fz_annot *annot;
     ^~~~~~~~
     pdf_annot
./link.c:1991:18: error: implicit declaration of function 'fz_first_annot'; did you mean 'pdf_first_annot'? [-Werror=implicit-function-declaration]
     for (annot = fz_first_annot (state.ctx, page->fzpage);
                  ^~~~~~~~~~~~~~
                  pdf_first_annot
./link.c:1991:16: error: assignment makes pointer from integer without a cast [-Werror=int-conversion]
     for (annot = fz_first_annot (state.ctx, page->fzpage);
                ^
./link.c:1993:18: error: implicit declaration of function 'fz_next_annot'; did you mean 'pdf_next_annot'? [-Werror=implicit-function-declaration]
          annot = fz_next_annot (state.ctx, annot)) {
                  ^~~~~~~~~~~~~
                  pdf_next_annot
./link.c:1993:16: error: assignment makes pointer from integer without a cast [-Werror=int-conversion]
          annot = fz_next_annot (state.ctx, annot)) {
                ^
./link.c:2004:20: error: assignment makes pointer from integer without a cast [-Werror=int-conversion]
         for (annot = fz_first_annot (state.ctx, page->fzpage), i = 0;
                    ^
./link.c:2006:20: error: assignment makes pointer from integer without a cast [-Werror=int-conversion]
              annot = fz_next_annot (state.ctx, annot), i++) {
                    ^
./link.c:2009:20: error: implicit declaration of function 'fz_bound_annot'; did you mean 'pdf_bound_annot'? [-Werror=implicit-function-declaration]
             rect = fz_bound_annot (state.ctx, annot);
                    ^~~~~~~~~~~~~~
                    pdf_bound_annot
./link.c:2009:18: error: incompatible types when assigning to type 'fz_rect {aka struct fz_rect_s}' from type 'int'
             rect = fz_bound_annot (state.ctx, annot);
                  ^
./link.c: In function 'ensureslinks':
./link.c:2070:18: error: incompatible types when assigning to type 'fz_rect {aka struct fz_rect_s}' from type 'int'
             rect = fz_bound_annot (state.ctx, page->annots[j].annot);
                  ^
./link.c: In function 'getannot':
./link.c:2377:18: error: incompatible types when assigning to type 'fz_rect {aka struct fz_rect_s}' from type 'int'
             rect = fz_bound_annot (state.ctx, a->annot);
                  ^
./link.c: In function 'ml_addannot':
./link.c:3678:9: error: implicit declaration of function 'pdf_set_text_annot_position'; did you mean 'pdf_set_annot_author'? [-Werror=implicit-function-declaration]
         pdf_set_text_annot_position (state.ctx, annot, p);
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
         pdf_set_annot_author
cc1: all warnings being treated as errors
ocamlc -ccopt "-g -std=c99 -O2 -I build/mupdf/include -I build/mupdf/thirdparty/freetype/include -Wall -Werror -Wextra -pedantic -DCACHE_PAGEREFS -DKeySym=uint32_t -D_POSIX_C_SOURCE -MMD -MF build/link.o.dep -MT_ -o build/link.o" ./link.c failed
fail 3 sec
```
