From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 4.12.0 -> 4.13.0
Date: Wed, 15 Apr 2020 20:25:05 +0000
Message-ID: <84370.c614261994@nixpkgs.nixlore.dev>
In-Reply-To: <84370@nixpkgs.nixlore.dev>
References: <84370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84370#issuecomment-614261994
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace here is the log of last failure:
```


nix-build --pure /run/media/anderson/SOURCES/github/nixos/nixpkgs/ -A calibre
these derivations will be built:
  /nix/store/kx7sna6ccdxpvcv4r639bg8c9fb7g7mf-calibre-4.13.0.drv
building '/nix/store/kx7sna6ccdxpvcv4r639bg8c9fb7g7mf-calibre-4.13.0.drv'...
qmakePrePhase
unpacking sources
unpacking source archive /nix/store/jdkwrbwi2w6k24asnpzk91jqazmv0bhp-calibre-4.13.0.tar.xz
source root is calibre-4.13.0
setting SOURCE_DATE_EPOCH to timestamp 1585288948 of file calibre-4.13.0/man-pages/tr/man1/web2disk.1
patching sources
applying patch /nix/store/1442hsfaj6iw5s08h13w6s1v6zazn07s-disable_plugins.patch
patching file src/calibre/gui2/actions/preferences.py
Hunk #1 succeeded at 30 with fuzz 2 (offset 2 lines).
applying patch /nix/store/l042hpvp785l8424slj5nqrncrh6jmzm-no_updates_dialog.patch
patching file src/calibre/gui2/main.py
Hunk #1 succeeded at 51 (offset 14 lines).
applying patch /nix/store/qdaan22nwhppgj0df96gs02wzg006x3s-dont_build_unrar_plugin.patch
patching file src/calibre/ebooks/metadata/archive.py
Hunk #1 succeeded at 69 (offset 25 lines).
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
glibPreInstallPhase
glibPreInstallPhase
installing

*
* Running build
*


####### Building extension hunspell #######
Compiling hunspell
g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/sylidhqag8kxl8aw73vyjwzx6kxfy5xk-hunspell-1.7.0-dev/include/hunspell -c /build/calibre-4.13.0/src/calibre/utils/spell/hunspell_wrapper.cpp -o /build/calibre-4.13.0/build/3/objects/hunspell/hunspell_wrapper.o

Linking hunspell


 g++ /build/calibre-4.13.0/build/3/objects/hunspell/hunspell_wrapper.o -o /build/calibre-4.13.0/src/calibre/plugins/3/hunspell.so -Wall -shared -lpython3.7m -L/nix/store/8m63s7z26xg08h6nhqrcks20psyk7kyp-hunspell-1.7.0/lib -lhunspell-1.7



####### Building extension hyphen #######
Compiling hyphen
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c99 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/utils/hyphenation/hyphen.c -o /build/calibre-4.13.0/build/3/objects/hyphen/hyphen.o

Linking hyphen


 gcc /build/calibre-4.13.0/build/3/objects/hyphen/hyphen.o -o /build/calibre-4.13.0/src/calibre/plugins/3/hyphen.so -Wall -shared -lpython3.7m -lhyphen



####### Building extension unicode_names #######
Compiling unicode_names
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c99 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/unicode_names/unicode_names.c -o /build/calibre-4.13.0/build/3/objects/unicode_names/unicode_names.o

Linking unicode_names


 gcc /build/calibre-4.13.0/build/3/objects/unicode_names/unicode_names.o -o /build/calibre-4.13.0/src/calibre/plugins/3/unicode_names.so -Wall -shared -lpython3.7m



####### Building extension speedup #######
Compiling speedup
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/utils/speedup.c -o /build/calibre-4.13.0/build/3/objects/speedup/speedup.o

Linking speedup


 gcc /build/calibre-4.13.0/build/3/objects/speedup/speedup.o -o /build/calibre-4.13.0/src/calibre/plugins/3/speedup.so -Wall -shared -lpython3.7m -lm



####### Building extension certgen #######
Compiling certgen
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/utils/certgen.c -o /build/calibre-4.13.0/build/3/objects/certgen/certgen.o

Linking certgen


 gcc /build/calibre-4.13.0/build/3/objects/certgen/certgen.o -o /build/calibre-4.13.0/src/calibre/plugins/3/certgen.so -Wall -shared -lpython3.7m -lcrypto



####### Building extension html_syntax_highlighter #######
Compiling html_syntax_highlighter
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/gui2/tweak_book/editor/syntax/html.c -o /build/calibre-4.13.0/build/3/objects/html_syntax_highlighter/html.o

Linking html_syntax_highlighter


 gcc /build/calibre-4.13.0/build/3/objects/html_syntax_highlighter/html.o -o /build/calibre-4.13.0/src/calibre/plugins/3/html_syntax_highlighter.so -Wall -shared -lpython3.7m



####### Building extension tokenizer #######
Compiling tokenizer
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/tinycss/tokenizer.c -o /build/calibre-4.13.0/build/3/objects/tokenizer/tokenizer.o

Linking tokenizer


 gcc /build/calibre-4.13.0/build/3/objects/tokenizer/tokenizer.o -o /build/calibre-4.13.0/src/calibre/plugins/3/tokenizer.so -Wall -shared -lpython3.7m



####### Building extension _patiencediff_c #######
Compiling _patiencediff_c
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/gui2/tweak_book/diff/_patiencediff_c.c -o /build/calibre-4.13.0/build/3/objects/_patiencediff_c/_patiencediff_c.o

Linking _patiencediff_c


 gcc /build/calibre-4.13.0/build/3/objects/_patiencediff_c/_patiencediff_c.o -o /build/calibre-4.13.0/src/calibre/plugins/3/_patiencediff_c.so -Wall -shared -lpython3.7m



####### Building extension icu #######
Compiling icu
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/utils/icu.c -o /build/calibre-4.13.0/build/3/objects/icu/icu.o

Linking icu


 gcc /build/calibre-4.13.0/build/3/objects/icu/icu.o -o /build/calibre-4.13.0/src/calibre/plugins/3/icu.so -Wall -shared -lpython3.7m -licudata -licui18n -licuuc -licuio



####### Building extension matcher #######
Compiling matcher
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/utils/matcher.c -o /build/calibre-4.13.0/build/3/objects/matcher/matcher.o

Linking matcher


 gcc /build/calibre-4.13.0/build/3/objects/matcher/matcher.o -o /build/calibre-4.13.0/src/calibre/plugins/3/matcher.so -Wall -shared -lpython3.7m -licudata -licui18n -licuuc -licuio



####### Building extension sqlite_custom #######
Compiling sqlite_custom
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/library/sqlite_custom.c -o /build/calibre-4.13.0/build/3/objects/sqlite_custom/sqlite_custom.o

Linking sqlite_custom


 gcc /build/calibre-4.13.0/build/3/objects/sqlite_custom/sqlite_custom.o -o /build/calibre-4.13.0/src/calibre/plugins/3/sqlite_custom.so -Wall -shared -lpython3.7m



####### Building extension chmlib #######
Compiling chmlib
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DSWIG_COBJECT_TYPES -DSWIG_PYTHON_STRICT_BYTE_CHAR -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/utils/chm/swig_chm.c -o /build/calibre-4.13.0/build/3/objects/chmlib/swig_chm.o

Linking chmlib


 gcc /build/calibre-4.13.0/build/3/objects/chmlib/swig_chm.o -o /build/calibre-4.13.0/src/calibre/plugins/3/chmlib.so -Wall -shared -lpython3.7m -lchm



####### Building extension lzx #######
Compiling lzx
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-4.13.0/src/calibre/utils/lzx -c /build/calibre-4.13.0/src/calibre/utils/lzx/lzxd.c -o /build/calibre-4.13.0/build/3/objects/lzx/lzxd.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-4.13.0/src/calibre/utils/lzx -c /build/calibre-4.13.0/src/calibre/utils/lzx/lzxc.c -o /build/calibre-4.13.0/build/3/objects/lzx/lzxc.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-4.13.0/src/calibre/utils/lzx -c /build/calibre-4.13.0/src/calibre/utils/lzx/compressor.c -o /build/calibre-4.13.0/build/3/objects/lzx/compressor.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-4.13.0/src/calibre/utils/lzx -c /build/calibre-4.13.0/src/calibre/utils/lzx/lzxmodule.c -o /build/calibre-4.13.0/build/3/objects/lzx/lzxmodule.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-4.13.0/src/calibre/utils/lzx -c /build/calibre-4.13.0/src/calibre/utils/lzx/lzc.c -o /build/calibre-4.13.0/build/3/objects/lzx/lzc.o

Linking lzx


 gcc /build/calibre-4.13.0/build/3/objects/lzx/lzxd.o /build/calibre-4.13.0/build/3/objects/lzx/lzxc.o /build/calibre-4.13.0/build/3/objects/lzx/compressor.o /build/calibre-4.13.0/build/3/objects/lzx/lzxmodule.o /build/calibre-4.13.0/build/3/objects/lzx/lzc.o -o /build/calibre-4.13.0/src/calibre/plugins/3/lzx.so -Wall -shared -lpython3.7m



####### Building extension freetype #######
Compiling freetype
g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/wn7j6ssmqsz56vcz7c6y4m1w0dx1p521-freetype-2.10.1-dev/include/freetype2 -c /build/calibre-4.13.0/src/calibre/utils/fonts/freetype.cpp -o /build/calibre-4.13.0/build/3/objects/freetype/freetype.o

Linking freetype


 g++ /build/calibre-4.13.0/build/3/objects/freetype/freetype.o -o /build/calibre-4.13.0/src/calibre/plugins/3/freetype.so -Wall -shared -lpython3.7m -L/nix/store/xrq4n5k4l02bffxkm1af3c5v4ccfxilc-freetype-2.10.1/lib -lfreetype



####### Building extension msdes #######
Compiling msdes
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-4.13.0/src/calibre/utils/msdes -c /build/calibre-4.13.0/src/calibre/utils/msdes/des.c -o /build/calibre-4.13.0/build/3/objects/msdes/des.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -I/build/calibre-4.13.0/src/calibre/utils/msdes -c /build/calibre-4.13.0/src/calibre/utils/msdes/msdesmodule.c -o /build/calibre-4.13.0/build/3/objects/msdes/msdesmodule.o

Linking msdes


 gcc /build/calibre-4.13.0/build/3/objects/msdes/des.o /build/calibre-4.13.0/build/3/objects/msdes/msdesmodule.o -o /build/calibre-4.13.0/src/calibre/plugins/3/msdes.so -Wall -shared -lpython3.7m



####### Building extension cPalmdoc #######
Compiling cPalmdoc
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/ebooks/compression/palmdoc.c -o /build/calibre-4.13.0/build/3/objects/cPalmdoc/palmdoc.o

Linking cPalmdoc


 gcc /build/calibre-4.13.0/build/3/objects/cPalmdoc/palmdoc.o -o /build/calibre-4.13.0/src/calibre/plugins/3/cPalmdoc.so -Wall -shared -lpython3.7m



####### Building extension bzzdec #######
Compiling bzzdec
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/ebooks/djvu/bzzdecoder.c -o /build/calibre-4.13.0/build/3/objects/bzzdec/bzzdecoder.o

Linking bzzdec


 gcc /build/calibre-4.13.0/build/3/objects/bzzdec/bzzdecoder.o -o /build/calibre-4.13.0/src/calibre/plugins/3/bzzdec.so -Wall -shared -lpython3.7m



####### Building extension podofo #######
Compiling podofo
g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo -c /build/calibre-4.13.0/src/calibre/utils/podofo/fonts.cpp -o /build/calibre-4.13.0/build/3/objects/podofo/fonts.o
In file included from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/fonts.cpp:8:
/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:466:17: warning: ‘template<class> class std::auto_ptr’ is deprecated [-Wdeprecated-declarations]
  466 |     static std::auto_ptr<PdfFilter> Create( const EPdfFilter eFilter );
      |                 ^~~~~~~~
In file included from /nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/memory:80,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:37,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/fonts.cpp:8:
/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/bits/unique_ptr.h:53:28: note: declared here
   53 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo -c /build/calibre-4.13.0/src/calibre/utils/podofo/utils.cpp -o /build/calibre-4.13.0/build/3/objects/podofo/utils.o
In file included from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/utils.cpp:8:
/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:466:17: warning: ‘template<class> class std::auto_ptr’ is deprecated [-Wdeprecated-declarations]
  466 |     static std::auto_ptr<PdfFilter> Create( const EPdfFilter eFilter );
      |                 ^~~~~~~~
In file included from /nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/memory:80,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:37,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/utils.cpp:8:
/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/bits/unique_ptr.h:53:28: note: declared here
   53 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo -c /build/calibre-4.13.0/src/calibre/utils/podofo/output.cpp -o /build/calibre-4.13.0/build/3/objects/podofo/output.o
In file included from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/output.cpp:8:
/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:466:17: warning: ‘template<class> class std::auto_ptr’ is deprecated [-Wdeprecated-declarations]
  466 |     static std::auto_ptr<PdfFilter> Create( const EPdfFilter eFilter );
      |                 ^~~~~~~~
In file included from /nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/memory:80,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:37,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/output.cpp:8:
/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/bits/unique_ptr.h:53:28: note: declared here
   53 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo -c /build/calibre-4.13.0/src/calibre/utils/podofo/podofo.cpp -o /build/calibre-4.13.0/build/3/objects/podofo/podofo.o
In file included from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/podofo.cpp:6:
/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:466:17: warning: ‘template<class> class std::auto_ptr’ is deprecated [-Wdeprecated-declarations]
  466 |     static std::auto_ptr<PdfFilter> Create( const EPdfFilter eFilter );
      |                 ^~~~~~~~
In file included from /nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/memory:80,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:37,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/podofo.cpp:6:
/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/bits/unique_ptr.h:53:28: note: declared here
   53 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo -c /build/calibre-4.13.0/src/calibre/utils/podofo/outline.cpp -o /build/calibre-4.13.0/build/3/objects/podofo/outline.o
In file included from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/outline.cpp:8:
/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:466:17: warning: ‘template<class> class std::auto_ptr’ is deprecated [-Wdeprecated-declarations]
  466 |     static std::auto_ptr<PdfFilter> Create( const EPdfFilter eFilter );
      |                 ^~~~~~~~
In file included from /nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/memory:80,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:37,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/outline.cpp:8:
/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/bits/unique_ptr.h:53:28: note: declared here
   53 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo -c /build/calibre-4.13.0/src/calibre/utils/podofo/outlines.cpp -o /build/calibre-4.13.0/build/3/objects/podofo/outlines.o
In file included from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/outlines.cpp:8:
/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:466:17: warning: ‘template<class> class std::auto_ptr’ is deprecated [-Wdeprecated-declarations]
  466 |     static std::auto_ptr<PdfFilter> Create( const EPdfFilter eFilter );
      |                 ^~~~~~~~
In file included from /nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/memory:80,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:37,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/outlines.cpp:8:
/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/bits/unique_ptr.h:53:28: note: declared here
   53 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo -c /build/calibre-4.13.0/src/calibre/utils/podofo/impose.cpp -o /build/calibre-4.13.0/build/3/objects/podofo/impose.o
In file included from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/impose.cpp:8:
/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:466:17: warning: ‘template<class> class std::auto_ptr’ is deprecated [-Wdeprecated-declarations]
  466 |     static std::auto_ptr<PdfFilter> Create( const EPdfFilter eFilter );
      |                 ^~~~~~~~
In file included from /nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/memory:80,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:37,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/impose.cpp:8:
/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/bits/unique_ptr.h:53:28: note: declared here
   53 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo -c /build/calibre-4.13.0/src/calibre/utils/podofo/images.cpp -o /build/calibre-4.13.0/build/3/objects/podofo/images.o
In file included from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/images.cpp:8:
/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:466:17: warning: ‘template<class> class std::auto_ptr’ is deprecated [-Wdeprecated-declarations]
  466 |     static std::auto_ptr<PdfFilter> Create( const EPdfFilter eFilter );
      |                 ^~~~~~~~
In file included from /nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/memory:80,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:37,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/images.cpp:8:
/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/bits/unique_ptr.h:53:28: note: declared here
   53 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~

g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo -c /build/calibre-4.13.0/src/calibre/utils/podofo/doc.cpp -o /build/calibre-4.13.0/build/3/objects/podofo/doc.o
In file included from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/doc.cpp:8:
/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:466:17: warning: ‘template<class> class std::auto_ptr’ is deprecated [-Wdeprecated-declarations]
  466 |     static std::auto_ptr<PdfFilter> Create( const EPdfFilter eFilter );
      |                 ^~~~~~~~
In file included from /nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/memory:80,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFilter.h:37,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfStream.h:40,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/base/PdfFileStream.h:39,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo-base.h:55,
                 from /nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include/podofo/podofo.h:47,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/global.h:14,
                 from /build/calibre-4.13.0/src/calibre/utils/podofo/doc.cpp:8:
/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/bits/unique_ptr.h:53:28: note: declared here
   53 |   template<typename> class auto_ptr;
      |                            ^~~~~~~~

Linking podofo


 g++ /build/calibre-4.13.0/build/3/objects/podofo/fonts.o /build/calibre-4.13.0/build/3/objects/podofo/utils.o /build/calibre-4.13.0/build/3/objects/podofo/output.o /build/calibre-4.13.0/build/3/objects/podofo/podofo.o /build/calibre-4.13.0/build/3/objects/podofo/outline.o /build/calibre-4.13.0/build/3/objects/podofo/outlines.o /build/calibre-4.13.0/build/3/objects/podofo/impose.o /build/calibre-4.13.0/build/3/objects/podofo/images.o /build/calibre-4.13.0/build/3/objects/podofo/doc.o -o /build/calibre-4.13.0/src/calibre/plugins/3/podofo.so -Wall -shared -lpython3.7m -L/nix/store/6686lw7dvhzm1xldvbvg6jbfpcfxamdr-podofo-0.9.6-lib/lib -lpodofo



####### Building extension html_as_json #######
Compiling html_as_json
g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -std=c++11 -DCALIBRE_MODINIT_FUNC=extern "C" __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/srv/html_as_json.cpp -o /build/calibre-4.13.0/build/3/objects/html_as_json/html_as_json.o

Linking html_as_json


 g++ /build/calibre-4.13.0/build/3/objects/html_as_json/html_as_json.o -o /build/calibre-4.13.0/src/calibre/plugins/3/html_as_json.so -Wall -shared -lpython3.7m



####### Building extension pictureflow #######
/nix/store/wrs4llmj8l72rqbkkbg0pm24a913r6rv-python3.7-sip-4.19.18/bin/sip -w -c /build/calibre-4.13.0/build/3/pyqt/pictureflow -b /build/calibre-4.13.0/build/3/pyqt/pictureflow/pictureflow.sip.sbf -I/nix/store/23pa59ff7780xg8l6md89fyzamz816fl-python3.7-pyqt-5.13.0/share/sip/PyQt5 -n PyQt5.sip -t WS_X11 -t Qt_5_12_4 /build/calibre-4.13.0/src/calibre/gui2/pictureflow/pictureflow.sip

Info: creating stash file /build/calibre-4.13.0/build/3/pyqt/pictureflow/.qmake.stash
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/gui2/pictureflow -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o pictureflow.o ../../../../src/calibre/gui2/pictureflow/pictureflow.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/gui2/pictureflow -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o sippictureflowcmodule.o sippictureflowcmodule.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/gui2/pictureflow -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o sippictureflowPictureFlow.o sippictureflowPictureFlow.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/gui2/pictureflow -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o sippictureflowFlowImages.o sippictureflowFlowImages.cpp
g++ -pipe -O2 -Wall -W -dM -E -o moc_predefs.h /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/features/data/dummy.cpp
/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/bin/moc -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB --include /build/calibre-4.13.0/build/3/pyqt/pictureflow/moc_predefs.h -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -I/build/calibre-4.13.0/build/3/pyqt/pictureflow -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I/build/calibre-4.13.0/src/calibre/gui2/pictureflow -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include -I/nix/store/b12idp0fgg7fw2yx13xmvhdqvz9fl15a-libxml2-2.9.10-dev/include -I/nix/store/lmny1q17dgbyxkzg7rkxvjqgkj24q1af-zlib-1.2.11-dev/include -I/nix/store/mb2wlfkknwgsk7wcgca7i7mr9ic7blsj-libxslt-1.1.34-dev/include -I/nix/store/5ddrxnhbs3bxjyn4zn0gld809d4b0wv8-openssl-1.1.1d-dev/include -I/nix/store/3hmr4mv0sj62zpsaq8sky8saj4p9lb43-sqlite-3.31.1-dev/include -I/nix/store/jrzqqv25d07i9har1g7vl8v5z9swxlh0-harfbuzz-2.6.4-dev/include -I/nix/store/irsfc46n9n1rmdv40nkp3xbqh42vfzhj-graphite2-1.3.13/include -I/nix/store/bvp887h5g1gqm1bxjd61qbp0dn16rfnf-icu4c-64.2-dev/include -I/nix/store/7k7q4b8g1gvhfbkpl72b52qdv6wm9kja-libjpeg-turbo-2.0.3-dev/include -I/nix/store/jdwp5nclvvazsw6bmdacqgx87yyw2g0b-libpng-apng-1.6.37-dev/include -I/nix/store/i5sjigrl000i951xc21hzwsmp92vjk3s-libtiff-4.1.0-dev/include -I/nix/store/b4px92iwq3k41iv0a0652zdifxcwq37y-xz-5.2.4-dev/include -I/nix/store/axzw0ib6vv2chx9pw0lsqp6zh4hcriq7-pcre2-10.34-dev/include -I/nix/store/d4f3pj7b2k3qa32iw9k610n54k8q1l23-dbus-1.12.16-dev/include -I/nix/store/zw05fsy0x24nwfs60nrql59srzqzh9x6-expat-2.2.8-dev/include -I/nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include -I/nix/store/08bbpmxrlsfski3avp7r4a1jkby21wbi-libffi-3.3-dev/include -I/nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/include -I/nix/store/yvs36m3paini2vv5vjm0h8qkm0as463j-glibc-iconv-2.30/include -I/nix/store/y5zizjhldnc7ypn73ghdskxcd60ka5qp-systemd-243.7-dev/include -I/nix/store/j2mhf1xwcchj9zj3giqv7ynr0bs1qyja-fontconfig-2.12.6-dev/include -I/nix/store/wn7j6ssmqsz56vcz7c6y4m1w0dx1p521-freetype-2.10.1-dev/include -I/nix/store/hbg4mpamca2fqrmsy9c4cxjgx123nf7a-bzip2-1.0.6.0.1-dev/include -I/nix/store/d0ybsm1355dl3idvpqnq16kxw0352qjh-libX11-1.6.8-dev/include -I/nix/store/x7zbqbyfa8zcbdv8vc72i7krxzlw8qhb-xorgproto-2019.1/include -I/nix/store/na1rbkz1kw2pqhrgygrlakn4d0j8cnnc-libxcb-1.13.1-dev/include -I/nix/store/q742sqbhs9c14d6k4628nn7wfln9mk6b-libXcomposite-0.4.5-dev/include -I/nix/store/0wm8v44d672jskzc1dcs2pw2081w70jr-libXfixes-5.0.3-dev/include -I/nix/store/cgx2brz0mh4zz5c60k9ic7821r4ynh8b-libXext-1.3.4-dev/include -I/nix/store/7b54j6vmr9q66g7wbqsijx99k56007ww-libXau-1.0.9-dev/include -I/nix/store/yhjzcyqkc75vkw9z0fmka20lw8zrkwr0-libXi-1.7.10-dev/include -I/nix/store/n2p3av7sv0ck3dyz1sssknflv4l9hgf3-libXrender-0.9.10-dev/include -I/nix/store/5ri6vvds1rx93m2ycn6lykfm7wjppci1-libxkbcommon-0.10.0-dev/include -I/nix/store/wd4zx9j5x0038j5gdnfk3v1chlpsrc4h-xcb-util-0.4.0-dev/include -I/nix/store/i9vvnwgr1lrrlsajxl1ypwgvy2nf0bm3-xcb-util-image-0.4.0-dev/include -I/nix/store/2snw08104mrygxxkf9nf4951p6f5kn9i-xcb-util-keysyms-0.4.0-dev/include -I/nix/store/1kgghr6rwbiydkz673laxkslx3nj4nm4-xcb-util-renderutil-0.3.9-dev/include -I/nix/store/54sbz9h0hs65n1n4v2m915nrfhi36s8r-xcb-util-wm-0.4.1-dev/include -I/nix/store/3qgypk5ylcymwhy4b8wsayrcx4ci0lb8-libGL-1.2.0-dev/include -I/nix/store/x9ywfnhqx2232hy6hbmmvg9cjzzxnhrc-libglvnd-1.2.0-dev/include -I/nix/store/jvrl6m59mcafdlhwbbszq6knygjr90p6-qtwayland-5.12.7-dev/include -I/nix/store/hn3gz8hnd396475a8q7b707z074m8bn9-qtdeclarative-5.12.7-dev/include -I/nix/store/04wrav60yywcajvn5bap2yr0hmqisy67-qtsvg-5.12.7-dev/include -I/nix/store/0p5vydd5wb2kd5m6dzlmhqidv5kfvdrf-poppler-utils-0.85.0-dev/include -I/nix/store/g8brgfba7rnx14avhc3qailxpgiwq42f-openjpeg-2.3.1-dev/include -I/nix/store/l2nx2fg3r1ycfh9slf8cbcgg0r9fqag3-lcms2-2.9-dev/include -I/nix/store/lp12b7x75m7r2jlar6ldvj3n9wjy6ybc-cairo-1.16.0-dev/include -I/nix/store/f7d8i28lqh372wyk1nd64zqvl9pjv2bj-pixman-0.38.4/include -I/nix/store/725dgw3qs4jqp4rx5rsc8bc93q1c8x4y-curl-7.68.0-dev/include -I/nix/store/r0q1wib6py6bw3azk97dh60p0s9kghjm-nghttp2-1.40.0-dev/include -I/nix/store/b0i0m0csqvsklmwajqncg2cf7va5njdc-libkrb5-1.18-dev/include -I/nix/store/qjala3xwdf8yrw36nqmac3a1sri58157-libssh2-1.9.0-dev/include -I/nix/store/qcm2z13aiyhhkgn8nvp1divp210xvhxk-nss-3.51-dev/include -I/nix/store/gai6f38w9cpdki2nvwyqlv98agx5lfx9-nspr-4.25-dev/include -I/nix/store/69863611d4zi7vyr4msngr8p0sfhx8in-imagemagick-6.9.10-71-dev/include -I/nix/store/00a5jxydkzk52zprpg6lb6ms8jz99m0m-fftw-double-3.3.8-dev/include -I/nix/store/szy8vf4jp9rpvaawca79yi3nhsz2ivpg-libXt-1.2.0-dev/include -I/nix/store/wfz10wh6y8h3haw568797cwxs6gqwamr-libSM-1.2.3-dev/include -I/nix/store/dlv3anp2mzjk6gmnvvczl37c0fl7076a-libICE-1.0.10-dev/include -I/nix/store/zqiwx1bd8b8yl17rgpjjvlnbzzik1bcm-libwebp-1.0.3/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/1l9vm3yv7j4mdrxwf8h93ir8ifdaz5n0-chmlib-0.40a/include -I/nix/store/sylidhqag8kxl8aw73vyjwzx6kxfy5xk-hunspell-1.7.0-dev/include -I/nix/store/yb4cvgs6nvas4a6npvn9fg5rn5srnrz5-hyphen-2.8.8/include -I/nix/store/zilqijbnd4yrq2fq1ji78j4ipqnamkhs-libusb-1.0.23-dev/include -I/nix/store/iqwy94cs70sc1bd47j0vwxvgg5j1hcld-libmtp-1.1.17-dev/include -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include -I/nix/store/cm0pq4v090qzv5lrhip3inz67jarcsgm-python3.7-dbus-python-1.2.12-dev/include -I/nix/store/y5q9hfgg7pk9khgd0q45bms7gmk9nvnx-python3.7-PyQt5.sip-4.19.18/include -I/nix/store/wrs4llmj8l72rqbkkbg0pm24a913r6rv-python3.7-sip-4.19.18/include -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0 -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/x86_64-unknown-linux-gnu -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/backward -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/lib/gcc/x86_64-unknown-linux-gnu/9.2.0/include -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/lib/gcc/x86_64-unknown-linux-gnu/9.2.0/include-fixed -I/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include ../../../../src/calibre/gui2/pictureflow/pictureflow.h -o moc_pictureflow.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/gui2/pictureflow -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o moc_pictureflow.o moc_pictureflow.cpp
rm -f libpictureflow.so
g++ -Wl,--version-script=pictureflow.exp -Wl,-O1 -Wl,-rpath,/nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib -shared -o libpictureflow.so pictureflow.o sippictureflowcmodule.o sippictureflowPictureFlow.o sippictureflowFlowImages.o moc_pictureflow.o  -L/nix/store/d0ahcim3p9dv6b01nnmx5nvx7qggnki3-libGL-1.2.0/lib /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Widgets.so /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Gui.so /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Core.so /nix/store/2c39ykkvglbnk8z6mszbrp3ddj0wb57d-libglvnd-1.2.0/lib/libGL.so -lpthread

####### Building extension progress_indicator #######
/nix/store/wrs4llmj8l72rqbkkbg0pm24a913r6rv-python3.7-sip-4.19.18/bin/sip -w -c /build/calibre-4.13.0/build/3/pyqt/progress_indicator -b /build/calibre-4.13.0/build/3/pyqt/progress_indicator/QProgressIndicator.sip.sbf -I/nix/store/23pa59ff7780xg8l6md89fyzamz816fl-python3.7-pyqt-5.13.0/share/sip/PyQt5 -n PyQt5.sip -t WS_X11 -t Qt_5_12_4 /build/calibre-4.13.0/src/calibre/gui2/progress_indicator/QProgressIndicator.sip

Info: creating stash file /build/calibre-4.13.0/build/3/pyqt/progress_indicator/.qmake.stash
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/gui2/progress_indicator -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o QProgressIndicator.o ../../../../src/calibre/gui2/progress_indicator/QProgressIndicator.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/gui2/progress_indicator -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o sipprogress_indicatorcmodule.o sipprogress_indicatorcmodule.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/gui2/progress_indicator -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o sipprogress_indicatorQHash18000100QString.o sipprogress_indicatorQHash18000100QString.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/gui2/progress_indicator -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o sipprogress_indicatorQProgressIndicator.o sipprogress_indicatorQProgressIndicator.cpp
g++ -pipe -O2 -Wall -W -dM -E -o moc_predefs.h /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/features/data/dummy.cpp
/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/bin/moc -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB --include /build/calibre-4.13.0/build/3/pyqt/progress_indicator/moc_predefs.h -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -I/build/calibre-4.13.0/build/3/pyqt/progress_indicator -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I/build/calibre-4.13.0/src/calibre/gui2/progress_indicator -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include -I/nix/store/b12idp0fgg7fw2yx13xmvhdqvz9fl15a-libxml2-2.9.10-dev/include -I/nix/store/lmny1q17dgbyxkzg7rkxvjqgkj24q1af-zlib-1.2.11-dev/include -I/nix/store/mb2wlfkknwgsk7wcgca7i7mr9ic7blsj-libxslt-1.1.34-dev/include -I/nix/store/5ddrxnhbs3bxjyn4zn0gld809d4b0wv8-openssl-1.1.1d-dev/include -I/nix/store/3hmr4mv0sj62zpsaq8sky8saj4p9lb43-sqlite-3.31.1-dev/include -I/nix/store/jrzqqv25d07i9har1g7vl8v5z9swxlh0-harfbuzz-2.6.4-dev/include -I/nix/store/irsfc46n9n1rmdv40nkp3xbqh42vfzhj-graphite2-1.3.13/include -I/nix/store/bvp887h5g1gqm1bxjd61qbp0dn16rfnf-icu4c-64.2-dev/include -I/nix/store/7k7q4b8g1gvhfbkpl72b52qdv6wm9kja-libjpeg-turbo-2.0.3-dev/include -I/nix/store/jdwp5nclvvazsw6bmdacqgx87yyw2g0b-libpng-apng-1.6.37-dev/include -I/nix/store/i5sjigrl000i951xc21hzwsmp92vjk3s-libtiff-4.1.0-dev/include -I/nix/store/b4px92iwq3k41iv0a0652zdifxcwq37y-xz-5.2.4-dev/include -I/nix/store/axzw0ib6vv2chx9pw0lsqp6zh4hcriq7-pcre2-10.34-dev/include -I/nix/store/d4f3pj7b2k3qa32iw9k610n54k8q1l23-dbus-1.12.16-dev/include -I/nix/store/zw05fsy0x24nwfs60nrql59srzqzh9x6-expat-2.2.8-dev/include -I/nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include -I/nix/store/08bbpmxrlsfski3avp7r4a1jkby21wbi-libffi-3.3-dev/include -I/nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/include -I/nix/store/yvs36m3paini2vv5vjm0h8qkm0as463j-glibc-iconv-2.30/include -I/nix/store/y5zizjhldnc7ypn73ghdskxcd60ka5qp-systemd-243.7-dev/include -I/nix/store/j2mhf1xwcchj9zj3giqv7ynr0bs1qyja-fontconfig-2.12.6-dev/include -I/nix/store/wn7j6ssmqsz56vcz7c6y4m1w0dx1p521-freetype-2.10.1-dev/include -I/nix/store/hbg4mpamca2fqrmsy9c4cxjgx123nf7a-bzip2-1.0.6.0.1-dev/include -I/nix/store/d0ybsm1355dl3idvpqnq16kxw0352qjh-libX11-1.6.8-dev/include -I/nix/store/x7zbqbyfa8zcbdv8vc72i7krxzlw8qhb-xorgproto-2019.1/include -I/nix/store/na1rbkz1kw2pqhrgygrlakn4d0j8cnnc-libxcb-1.13.1-dev/include -I/nix/store/q742sqbhs9c14d6k4628nn7wfln9mk6b-libXcomposite-0.4.5-dev/include -I/nix/store/0wm8v44d672jskzc1dcs2pw2081w70jr-libXfixes-5.0.3-dev/include -I/nix/store/cgx2brz0mh4zz5c60k9ic7821r4ynh8b-libXext-1.3.4-dev/include -I/nix/store/7b54j6vmr9q66g7wbqsijx99k56007ww-libXau-1.0.9-dev/include -I/nix/store/yhjzcyqkc75vkw9z0fmka20lw8zrkwr0-libXi-1.7.10-dev/include -I/nix/store/n2p3av7sv0ck3dyz1sssknflv4l9hgf3-libXrender-0.9.10-dev/include -I/nix/store/5ri6vvds1rx93m2ycn6lykfm7wjppci1-libxkbcommon-0.10.0-dev/include -I/nix/store/wd4zx9j5x0038j5gdnfk3v1chlpsrc4h-xcb-util-0.4.0-dev/include -I/nix/store/i9vvnwgr1lrrlsajxl1ypwgvy2nf0bm3-xcb-util-image-0.4.0-dev/include -I/nix/store/2snw08104mrygxxkf9nf4951p6f5kn9i-xcb-util-keysyms-0.4.0-dev/include -I/nix/store/1kgghr6rwbiydkz673laxkslx3nj4nm4-xcb-util-renderutil-0.3.9-dev/include -I/nix/store/54sbz9h0hs65n1n4v2m915nrfhi36s8r-xcb-util-wm-0.4.1-dev/include -I/nix/store/3qgypk5ylcymwhy4b8wsayrcx4ci0lb8-libGL-1.2.0-dev/include -I/nix/store/x9ywfnhqx2232hy6hbmmvg9cjzzxnhrc-libglvnd-1.2.0-dev/include -I/nix/store/jvrl6m59mcafdlhwbbszq6knygjr90p6-qtwayland-5.12.7-dev/include -I/nix/store/hn3gz8hnd396475a8q7b707z074m8bn9-qtdeclarative-5.12.7-dev/include -I/nix/store/04wrav60yywcajvn5bap2yr0hmqisy67-qtsvg-5.12.7-dev/include -I/nix/store/0p5vydd5wb2kd5m6dzlmhqidv5kfvdrf-poppler-utils-0.85.0-dev/include -I/nix/store/g8brgfba7rnx14avhc3qailxpgiwq42f-openjpeg-2.3.1-dev/include -I/nix/store/l2nx2fg3r1ycfh9slf8cbcgg0r9fqag3-lcms2-2.9-dev/include -I/nix/store/lp12b7x75m7r2jlar6ldvj3n9wjy6ybc-cairo-1.16.0-dev/include -I/nix/store/f7d8i28lqh372wyk1nd64zqvl9pjv2bj-pixman-0.38.4/include -I/nix/store/725dgw3qs4jqp4rx5rsc8bc93q1c8x4y-curl-7.68.0-dev/include -I/nix/store/r0q1wib6py6bw3azk97dh60p0s9kghjm-nghttp2-1.40.0-dev/include -I/nix/store/b0i0m0csqvsklmwajqncg2cf7va5njdc-libkrb5-1.18-dev/include -I/nix/store/qjala3xwdf8yrw36nqmac3a1sri58157-libssh2-1.9.0-dev/include -I/nix/store/qcm2z13aiyhhkgn8nvp1divp210xvhxk-nss-3.51-dev/include -I/nix/store/gai6f38w9cpdki2nvwyqlv98agx5lfx9-nspr-4.25-dev/include -I/nix/store/69863611d4zi7vyr4msngr8p0sfhx8in-imagemagick-6.9.10-71-dev/include -I/nix/store/00a5jxydkzk52zprpg6lb6ms8jz99m0m-fftw-double-3.3.8-dev/include -I/nix/store/szy8vf4jp9rpvaawca79yi3nhsz2ivpg-libXt-1.2.0-dev/include -I/nix/store/wfz10wh6y8h3haw568797cwxs6gqwamr-libSM-1.2.3-dev/include -I/nix/store/dlv3anp2mzjk6gmnvvczl37c0fl7076a-libICE-1.0.10-dev/include -I/nix/store/zqiwx1bd8b8yl17rgpjjvlnbzzik1bcm-libwebp-1.0.3/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/1l9vm3yv7j4mdrxwf8h93ir8ifdaz5n0-chmlib-0.40a/include -I/nix/store/sylidhqag8kxl8aw73vyjwzx6kxfy5xk-hunspell-1.7.0-dev/include -I/nix/store/yb4cvgs6nvas4a6npvn9fg5rn5srnrz5-hyphen-2.8.8/include -I/nix/store/zilqijbnd4yrq2fq1ji78j4ipqnamkhs-libusb-1.0.23-dev/include -I/nix/store/iqwy94cs70sc1bd47j0vwxvgg5j1hcld-libmtp-1.1.17-dev/include -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include -I/nix/store/cm0pq4v090qzv5lrhip3inz67jarcsgm-python3.7-dbus-python-1.2.12-dev/include -I/nix/store/y5q9hfgg7pk9khgd0q45bms7gmk9nvnx-python3.7-PyQt5.sip-4.19.18/include -I/nix/store/wrs4llmj8l72rqbkkbg0pm24a913r6rv-python3.7-sip-4.19.18/include -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0 -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/x86_64-unknown-linux-gnu -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/backward -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/lib/gcc/x86_64-unknown-linux-gnu/9.2.0/include -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/lib/gcc/x86_64-unknown-linux-gnu/9.2.0/include-fixed -I/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include ../../../../src/calibre/gui2/progress_indicator/QProgressIndicator.h -o moc_QProgressIndicator.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/gui2/progress_indicator -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o moc_QProgressIndicator.o moc_QProgressIndicator.cpp
rm -f libprogress_indicator.so
g++ -Wl,--version-script=progress_indicator.exp -Wl,-O1 -Wl,-rpath,/nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib -shared -o libprogress_indicator.so QProgressIndicator.o sipprogress_indicatorcmodule.o sipprogress_indicatorQHash18000100QString.o sipprogress_indicatorQProgressIndicator.o moc_QProgressIndicator.o  -L/nix/store/d0ahcim3p9dv6b01nnmx5nvx7qggnki3-libGL-1.2.0/lib /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Widgets.so /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Gui.so /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Core.so /nix/store/2c39ykkvglbnk8z6mszbrp3ddj0wb57d-libglvnd-1.2.0/lib/libGL.so -lpthread

####### Building extension imageops #######
/nix/store/wrs4llmj8l72rqbkkbg0pm24a913r6rv-python3.7-sip-4.19.18/bin/sip -w -c /build/calibre-4.13.0/build/3/pyqt/imageops -b /build/calibre-4.13.0/build/3/pyqt/imageops/imageops.sip.sbf -I/nix/store/23pa59ff7780xg8l6md89fyzamz816fl-python3.7-pyqt-5.13.0/share/sip/PyQt5 -n PyQt5.sip -t WS_X11 -t Qt_5_12_4 /build/calibre-4.13.0/src/calibre/utils/imageops/imageops.sip

Info: creating stash file /build/calibre-4.13.0/build/3/pyqt/imageops/.qmake.stash
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/utils/imageops -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o imageops.o ../../../../src/calibre/utils/imageops/imageops.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/utils/imageops -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o ordered_dither.o ../../../../src/calibre/utils/imageops/ordered_dither.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/utils/imageops -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o quantize.o ../../../../src/calibre/utils/imageops/quantize.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -isystem /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -I../../../../src/calibre/utils/imageops -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o sipimageopscmodule.o sipimageopscmodule.cpp
rm -f libimageops.so
g++ -Wl,--version-script=imageops.exp -Wl,-O1 -Wl,-rpath,/nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib -shared -o libimageops.so imageops.o ordered_dither.o quantize.o sipimageopscmodule.o  -L/nix/store/d0ahcim3p9dv6b01nnmx5nvx7qggnki3-libGL-1.2.0/lib /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Widgets.so /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Gui.so /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Core.so /nix/store/2c39ykkvglbnk8z6mszbrp3ddj0wb57d-libglvnd-1.2.0/lib/libGL.so -lpthread

####### Building extension lzma_binding #######
Compiling lzma_binding
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -D_7ZIP_ST -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre_lzma/LzmaDec.c -o /build/calibre-4.13.0/build/3/objects/lzma_binding/LzmaDec.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -D_7ZIP_ST -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre_lzma/LzmaEnc.c -o /build/calibre-4.13.0/build/3/objects/lzma_binding/LzmaEnc.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -D_7ZIP_ST -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre_lzma/lzma_binding.c -o /build/calibre-4.13.0/build/3/objects/lzma_binding/lzma_binding.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -D_7ZIP_ST -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre_lzma/LzFind.c -o /build/calibre-4.13.0/build/3/objects/lzma_binding/LzFind.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -D_7ZIP_ST -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre_lzma/Lzma2Enc.c -o /build/calibre-4.13.0/build/3/objects/lzma_binding/Lzma2Enc.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -D_7ZIP_ST -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre_lzma/Lzma2Dec.c -o /build/calibre-4.13.0/build/3/objects/lzma_binding/Lzma2Dec.o

Linking lzma_binding


 gcc /build/calibre-4.13.0/build/3/objects/lzma_binding/LzmaDec.o /build/calibre-4.13.0/build/3/objects/lzma_binding/LzmaEnc.o /build/calibre-4.13.0/build/3/objects/lzma_binding/lzma_binding.o /build/calibre-4.13.0/build/3/objects/lzma_binding/LzFind.o /build/calibre-4.13.0/build/3/objects/lzma_binding/Lzma2Enc.o /build/calibre-4.13.0/build/3/objects/lzma_binding/Lzma2Dec.o -o /build/calibre-4.13.0/src/calibre/plugins/3/lzma_binding.so -Wall -shared -lpython3.7m



####### Building extension libusb #######
Compiling libusb
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/devices/libusb/libusb.c -o /build/calibre-4.13.0/build/3/objects/libusb/libusb.o

Linking libusb


 gcc /build/calibre-4.13.0/build/3/objects/libusb/libusb.o -o /build/calibre-4.13.0/src/calibre/plugins/3/libusb.so -Wall -shared -lpython3.7m -lusb-1.0



####### Building extension libmtp #######
Compiling libmtp
gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/devices/mtp/unix/libmtp.c -o /build/calibre-4.13.0/build/3/objects/libmtp/libmtp.o

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -fPIC -fvisibility=hidden -pthread -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include/python3.7m -O3 -DCALIBRE_MODINIT_FUNC= __attribute__ ((visibility ("default"))) PyObject* -c /build/calibre-4.13.0/src/calibre/devices/mtp/unix/devices.c -o /build/calibre-4.13.0/build/3/objects/libmtp/devices.o

Linking libmtp


 gcc /build/calibre-4.13.0/build/3/objects/libmtp/libmtp.o /build/calibre-4.13.0/build/3/objects/libmtp/devices.o -o /build/calibre-4.13.0/src/calibre/plugins/3/libmtp.so -Wall -shared -lpython3.7m -lmtp



####### Building headless QPA plugin #######
Info: creating stash file /build/calibre-4.13.0/build/3/headless/.qmake.stash
Project MESSAGE: This project is using private headers and will therefore be tied to this specific Qt module build version.
Project MESSAGE: Running this project against other versions of the Qt modules may crash at any arbitrary point.
Project MESSAGE: This is not a bug, but a result of using Qt internals. You have been warned!
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_FONTDATABASE_SUPPORT_LIB -DQT_SERVICE_SUPPORT_LIB -DQT_EVENTDISPATCHER_SUPPORT_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -isystem /nix/store/wn7j6ssmqsz56vcz7c6y4m1w0dx1p521-freetype-2.10.1-dev/include/freetype2 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport/5.12.7/QtFontDatabaseSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport/5.12.7/QtServiceSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport/5.12.7/QtEventDispatcherSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui/5.12.7/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore/5.12.7/QtCore -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtDBus -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o headless_integration.o /build/calibre-4.13.0/src/calibre/headless/headless_integration.cpp
g++ -pipe -O2 -Wall -W -dM -E -o moc_predefs.h /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/features/data/dummy.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_FONTDATABASE_SUPPORT_LIB -DQT_SERVICE_SUPPORT_LIB -DQT_EVENTDISPATCHER_SUPPORT_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -isystem /nix/store/wn7j6ssmqsz56vcz7c6y4m1w0dx1p521-freetype-2.10.1-dev/include/freetype2 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport/5.12.7/QtFontDatabaseSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport/5.12.7/QtServiceSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport/5.12.7/QtEventDispatcherSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui/5.12.7/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore/5.12.7/QtCore -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtDBus -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o headless_backingstore.o /build/calibre-4.13.0/src/calibre/headless/headless_backingstore.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_FONTDATABASE_SUPPORT_LIB -DQT_SERVICE_SUPPORT_LIB -DQT_EVENTDISPATCHER_SUPPORT_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -isystem /nix/store/wn7j6ssmqsz56vcz7c6y4m1w0dx1p521-freetype-2.10.1-dev/include/freetype2 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport/5.12.7/QtFontDatabaseSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport/5.12.7/QtServiceSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport/5.12.7/QtEventDispatcherSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui/5.12.7/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore/5.12.7/QtCore -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtDBus -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o fontconfig_database.o /build/calibre-4.13.0/src/calibre/headless/fontconfig_database.cpp
/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/bin/moc -DQT_NO_DEBUG -DQT_PLUGIN -DQT_FONTDATABASE_SUPPORT_LIB -DQT_SERVICE_SUPPORT_LIB -DQT_EVENTDISPATCHER_SUPPORT_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB --include /build/calibre-4.13.0/build/3/headless/moc_predefs.h -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -I/build/calibre-4.13.0/build/3/headless -I/nix/store/wn7j6ssmqsz56vcz7c6y4m1w0dx1p521-freetype-2.10.1-dev/include/freetype2 -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport/5.12.7 -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport/5.12.7/QtFontDatabaseSupport -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport/5.12.7 -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport/5.12.7/QtServiceSupport -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport/5.12.7 -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport/5.12.7/QtEventDispatcherSupport -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui/5.12.7 -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui/5.12.7/QtGui -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore/5.12.7 -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore/5.12.7/QtCore -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtDBus -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include -I/nix/store/b12idp0fgg7fw2yx13xmvhdqvz9fl15a-libxml2-2.9.10-dev/include -I/nix/store/lmny1q17dgbyxkzg7rkxvjqgkj24q1af-zlib-1.2.11-dev/include -I/nix/store/mb2wlfkknwgsk7wcgca7i7mr9ic7blsj-libxslt-1.1.34-dev/include -I/nix/store/5ddrxnhbs3bxjyn4zn0gld809d4b0wv8-openssl-1.1.1d-dev/include -I/nix/store/3hmr4mv0sj62zpsaq8sky8saj4p9lb43-sqlite-3.31.1-dev/include -I/nix/store/jrzqqv25d07i9har1g7vl8v5z9swxlh0-harfbuzz-2.6.4-dev/include -I/nix/store/irsfc46n9n1rmdv40nkp3xbqh42vfzhj-graphite2-1.3.13/include -I/nix/store/bvp887h5g1gqm1bxjd61qbp0dn16rfnf-icu4c-64.2-dev/include -I/nix/store/7k7q4b8g1gvhfbkpl72b52qdv6wm9kja-libjpeg-turbo-2.0.3-dev/include -I/nix/store/jdwp5nclvvazsw6bmdacqgx87yyw2g0b-libpng-apng-1.6.37-dev/include -I/nix/store/i5sjigrl000i951xc21hzwsmp92vjk3s-libtiff-4.1.0-dev/include -I/nix/store/b4px92iwq3k41iv0a0652zdifxcwq37y-xz-5.2.4-dev/include -I/nix/store/axzw0ib6vv2chx9pw0lsqp6zh4hcriq7-pcre2-10.34-dev/include -I/nix/store/d4f3pj7b2k3qa32iw9k610n54k8q1l23-dbus-1.12.16-dev/include -I/nix/store/zw05fsy0x24nwfs60nrql59srzqzh9x6-expat-2.2.8-dev/include -I/nix/store/5mj5kkymfnkfdw6956n8nwxbxharcv8d-glib-2.62.5-dev/include -I/nix/store/08bbpmxrlsfski3avp7r4a1jkby21wbi-libffi-3.3-dev/include -I/nix/store/dsg776wmas4jvrclmv29dy96ylidq7wz-gettext-0.20.1/include -I/nix/store/yvs36m3paini2vv5vjm0h8qkm0as463j-glibc-iconv-2.30/include -I/nix/store/y5zizjhldnc7ypn73ghdskxcd60ka5qp-systemd-243.7-dev/include -I/nix/store/j2mhf1xwcchj9zj3giqv7ynr0bs1qyja-fontconfig-2.12.6-dev/include -I/nix/store/wn7j6ssmqsz56vcz7c6y4m1w0dx1p521-freetype-2.10.1-dev/include -I/nix/store/hbg4mpamca2fqrmsy9c4cxjgx123nf7a-bzip2-1.0.6.0.1-dev/include -I/nix/store/d0ybsm1355dl3idvpqnq16kxw0352qjh-libX11-1.6.8-dev/include -I/nix/store/x7zbqbyfa8zcbdv8vc72i7krxzlw8qhb-xorgproto-2019.1/include -I/nix/store/na1rbkz1kw2pqhrgygrlakn4d0j8cnnc-libxcb-1.13.1-dev/include -I/nix/store/q742sqbhs9c14d6k4628nn7wfln9mk6b-libXcomposite-0.4.5-dev/include -I/nix/store/0wm8v44d672jskzc1dcs2pw2081w70jr-libXfixes-5.0.3-dev/include -I/nix/store/cgx2brz0mh4zz5c60k9ic7821r4ynh8b-libXext-1.3.4-dev/include -I/nix/store/7b54j6vmr9q66g7wbqsijx99k56007ww-libXau-1.0.9-dev/include -I/nix/store/yhjzcyqkc75vkw9z0fmka20lw8zrkwr0-libXi-1.7.10-dev/include -I/nix/store/n2p3av7sv0ck3dyz1sssknflv4l9hgf3-libXrender-0.9.10-dev/include -I/nix/store/5ri6vvds1rx93m2ycn6lykfm7wjppci1-libxkbcommon-0.10.0-dev/include -I/nix/store/wd4zx9j5x0038j5gdnfk3v1chlpsrc4h-xcb-util-0.4.0-dev/include -I/nix/store/i9vvnwgr1lrrlsajxl1ypwgvy2nf0bm3-xcb-util-image-0.4.0-dev/include -I/nix/store/2snw08104mrygxxkf9nf4951p6f5kn9i-xcb-util-keysyms-0.4.0-dev/include -I/nix/store/1kgghr6rwbiydkz673laxkslx3nj4nm4-xcb-util-renderutil-0.3.9-dev/include -I/nix/store/54sbz9h0hs65n1n4v2m915nrfhi36s8r-xcb-util-wm-0.4.1-dev/include -I/nix/store/3qgypk5ylcymwhy4b8wsayrcx4ci0lb8-libGL-1.2.0-dev/include -I/nix/store/x9ywfnhqx2232hy6hbmmvg9cjzzxnhrc-libglvnd-1.2.0-dev/include -I/nix/store/jvrl6m59mcafdlhwbbszq6knygjr90p6-qtwayland-5.12.7-dev/include -I/nix/store/hn3gz8hnd396475a8q7b707z074m8bn9-qtdeclarative-5.12.7-dev/include -I/nix/store/04wrav60yywcajvn5bap2yr0hmqisy67-qtsvg-5.12.7-dev/include -I/nix/store/0p5vydd5wb2kd5m6dzlmhqidv5kfvdrf-poppler-utils-0.85.0-dev/include -I/nix/store/g8brgfba7rnx14avhc3qailxpgiwq42f-openjpeg-2.3.1-dev/include -I/nix/store/l2nx2fg3r1ycfh9slf8cbcgg0r9fqag3-lcms2-2.9-dev/include -I/nix/store/lp12b7x75m7r2jlar6ldvj3n9wjy6ybc-cairo-1.16.0-dev/include -I/nix/store/f7d8i28lqh372wyk1nd64zqvl9pjv2bj-pixman-0.38.4/include -I/nix/store/725dgw3qs4jqp4rx5rsc8bc93q1c8x4y-curl-7.68.0-dev/include -I/nix/store/r0q1wib6py6bw3azk97dh60p0s9kghjm-nghttp2-1.40.0-dev/include -I/nix/store/b0i0m0csqvsklmwajqncg2cf7va5njdc-libkrb5-1.18-dev/include -I/nix/store/qjala3xwdf8yrw36nqmac3a1sri58157-libssh2-1.9.0-dev/include -I/nix/store/qcm2z13aiyhhkgn8nvp1divp210xvhxk-nss-3.51-dev/include -I/nix/store/gai6f38w9cpdki2nvwyqlv98agx5lfx9-nspr-4.25-dev/include -I/nix/store/69863611d4zi7vyr4msngr8p0sfhx8in-imagemagick-6.9.10-71-dev/include -I/nix/store/00a5jxydkzk52zprpg6lb6ms8jz99m0m-fftw-double-3.3.8-dev/include -I/nix/store/szy8vf4jp9rpvaawca79yi3nhsz2ivpg-libXt-1.2.0-dev/include -I/nix/store/wfz10wh6y8h3haw568797cwxs6gqwamr-libSM-1.2.3-dev/include -I/nix/store/dlv3anp2mzjk6gmnvvczl37c0fl7076a-libICE-1.0.10-dev/include -I/nix/store/zqiwx1bd8b8yl17rgpjjvlnbzzik1bcm-libwebp-1.0.3/include -I/nix/store/pc81ivcv4n8mfxcbscwh3bnjlnmm3r49-podofo-0.9.6-dev/include -I/nix/store/1l9vm3yv7j4mdrxwf8h93ir8ifdaz5n0-chmlib-0.40a/include -I/nix/store/sylidhqag8kxl8aw73vyjwzx6kxfy5xk-hunspell-1.7.0-dev/include -I/nix/store/yb4cvgs6nvas4a6npvn9fg5rn5srnrz5-hyphen-2.8.8/include -I/nix/store/zilqijbnd4yrq2fq1ji78j4ipqnamkhs-libusb-1.0.23-dev/include -I/nix/store/iqwy94cs70sc1bd47j0vwxvgg5j1hcld-libmtp-1.1.17-dev/include -I/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/include -I/nix/store/cm0pq4v090qzv5lrhip3inz67jarcsgm-python3.7-dbus-python-1.2.12-dev/include -I/nix/store/y5q9hfgg7pk9khgd0q45bms7gmk9nvnx-python3.7-PyQt5.sip-4.19.18/include -I/nix/store/wrs4llmj8l72rqbkkbg0pm24a913r6rv-python3.7-sip-4.19.18/include -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0 -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/x86_64-unknown-linux-gnu -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include/c++/9.2.0/backward -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/lib/gcc/x86_64-unknown-linux-gnu/9.2.0/include -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/include -I/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/lib/gcc/x86_64-unknown-linux-gnu/9.2.0/include-fixed -I/nix/store/hycbi8v31600cimx211ilj8p922nharl-glibc-2.30-dev/include /build/calibre-4.13.0/src/calibre/headless/main.cpp -o main.moc
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_FONTDATABASE_SUPPORT_LIB -DQT_SERVICE_SUPPORT_LIB -DQT_EVENTDISPATCHER_SUPPORT_LIB -DQT_GUI_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -isystem /nix/store/wn7j6ssmqsz56vcz7c6y4m1w0dx1p521-freetype-2.10.1-dev/include/freetype2 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtFontDatabaseSupport/5.12.7/QtFontDatabaseSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtServiceSupport/5.12.7/QtServiceSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtEventDispatcherSupport/5.12.7/QtEventDispatcherSupport -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui/5.12.7/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore/5.12.7 -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore/5.12.7/QtCore -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtDBus -isystem /nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/include/QtCore -I. -I/nix/store/wdfiw6xykwpbzffqjyc8ryz9yjpq0fy4-mesa-19.3.3-dev/include -I/nix/store/ra0c9zj9arbp4cw9d8g0bixnh4hqqrdf-qtbase-5.12.7-dev/mkspecs/linux-g++ -o main.o /build/calibre-4.13.0/src/calibre/headless/main.cpp
rm -f libheadless.so
g++ -Wl,-O1 -Wl,-rpath,/nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib -shared -o libheadless.so headless_integration.o main.o headless_backingstore.o fontconfig_database.o  -L/nix/store/d0ahcim3p9dv6b01nnmx5nvx7qggnki3-libGL-1.2.0/lib /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5FontDatabaseSupport.a -L/nix/store/742vn8l56yq09hrzf6srb0a8rcymn392-icu4c-64.2/lib -L/nix/store/fgi7xhmh3hs2v5pzq2k8r4kw22h9yy9g-zlib-1.2.11/lib -L/nix/store/szwzp7fdrvks0vb9815mxav1xy935z6n-libjpeg-turbo-2.0.3/lib -L/nix/store/nal90khsld9fxnlk6rvilzsgkl7m29kq-harfbuzz-2.6.4/lib -L/nix/store/2lygwhmhagpi7k6pxnw8wimh6aiih5z2-openssl-1.1.1d/lib -L/nix/store/qnbcg7fw1pwqdkyq8gjwgxpb3kdd9pn9-libX11-1.6.8/lib -L/nix/store/974g78i54fr30h40pgyljlhcj96v69ii-libXext-1.3.4/lib -L/nix/store/9qbpcngn48lf85gdwlq0slpw6lbh4m3m-libXrender-0.9.10/lib -L/nix/store/l1r30xspxl78jv81fdr0k5if88j21frr-cups-2.3.1-lib/lib -L/nix/store/m0kk57n7l192lm04mm84n2jqb9rqhqaa-mariadb-connector-c-3.1.7/lib /nix/store/yqggn8nm2qhjcqzijwkfgl2k8cvxr19r-fontconfig-2.12.6-lib/lib/libfontconfig.so /nix/store/xrq4n5k4l02bffxkm1af3c5v4ccfxilc-freetype-2.10.1/lib/libfreetype.so /nix/store/fgi7xhmh3hs2v5pzq2k8r4kw22h9yy9g-zlib-1.2.11/lib/libz.so /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5ServiceSupport.a /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5EventDispatcherSupport.a /nix/store/56rgn6k5vc151lhxwl8ghnbbk80yghj3-glib-2.62.5/lib/libgthread-2.0.so /nix/store/56rgn6k5vc151lhxwl8ghnbbk80yghj3-glib-2.62.5/lib/libglib-2.0.so /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Gui.so /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5DBus.so /nix/store/lpd9y66sidhqs3ac2fhc6jywr7xw20z5-qtbase-5.12.7/lib/libQt5Core.so /nix/store/2c39ykkvglbnk8z6mszbrp3ddj0wb57d-libglvnd-1.2.0/lib/libGL.so -lpthread
mv -f libheadless.so /build/calibre-4.13.0/src/calibre/plugins/3/libheadless.so
* build took 91.1 seconds

*
* Running gui
*

        Compiling form /build/calibre-4.13.0/src/calibre/gui2/filename_pattern.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/device_drivers/configwidget.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/snb_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/font_key.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/debug.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/pmlz_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/lrf_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/heuristics.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/search_and_replace.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/pdf_input.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/rb_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/txt_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/fb2_input.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/mobi_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/xpath_wizard.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/epub_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/regex_builder.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/toc.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/page_setup.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/pdf_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/comic_input.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/look_and_feel.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/structure_detection.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/fb2_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/txt_input.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/rtf_input.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/metadata.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/azw3_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/xexp_edit.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/htmlz_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/docx_input.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/convert/pdb_output.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/store/basic_config_widget.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/store/stores/mobileread/cache_progress_dialog.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/store/stores/mobileread/store_dialog.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/store/stores/mobileread/adv_search_builder.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/store/search/search.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/store/search/adv_search_builder.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/store/config/chooser/chooser_widget.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/store/config/chooser/adv_search_builder.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/store/config/search/search_widget.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/choose_library.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/device_category_editor.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/metadata_bulk.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/match_books.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/catalog.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/choose_format_device.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/conversion_error.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/edit_authors_dialog.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/drm_error.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/tag_editor.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/jobs.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/smartdevice.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/password.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/quickview.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/tag_categories.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/delete_matching_from_device.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/comments_dialog.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/tag_list_editor.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/template_dialog.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/dialogs/confirm_delete_location.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/catalog/catalog_epub_mobi.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/catalog/catalog_tab_template.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/catalog/catalog_bibtex.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/wizard/stanza.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/wizard/send_email.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/wizard/library.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/wizard/kindle.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/wizard/finish.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/wizard/device.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/plugins.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/saving.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/metadata_sources.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/adding.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/behavior.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/save_template.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/look_feel.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/search.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/sending.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/toolbar.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/email.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/template_functions.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/plugboard.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/misc.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/preferences/columns.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/lrf_renderer/config.ui
        Compiling form /build/calibre-4.13.0/src/calibre/gui2/lrf_renderer/main.ui
Compiled 87 forms
Creating images.qrc
* gui took 4.5 seconds

*
* Running install
*

INSTALL paths:
        LIB: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/lib/calibre
        SHARE: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/share/calibre
Installing code to /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/lib/calibre
Installing resources to /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/share/calibre
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/ebook-device
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/ebook-meta
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/ebook-convert
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/ebook-polish
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/markdown-calibre
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/web2disk
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/calibre-server
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/lrf2lrs
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/lrs2lrf
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/calibre-debug
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/calibredb
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/calibre-parallel
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/calibre-customize
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/calibre-complete
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/fetch-ebook-metadata
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/calibre-smtp
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/calibre
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/lrfviewer
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/ebook-viewer
Installing binary: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/ebook-edit
Installing calibre environment module: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/lib/python3.7/site-packages/init_calibre.py
Setting up command-line completion...
Installing bash completion to: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/share/bash-completion/completions/
Setting up desktop integration...
Creating un-installer: /nix/store/fi81b75q0hxwxax113iig1wjp6482b8z-calibre-4.13.0/bin/calibre-uninstall


calibre successfully installed. You can start it by running the command calibre
* install took 19.8 seconds
glibPreFixupPhase
qtOwnPathsHook
glibPreFixupPhase
post-installation fixup
sed: no input files
builder for '/nix/store/kx7sna6ccdxpvcv4r639bg8c9fb7g7mf-calibre-4.13.0.drv' failed with exit code 4
error: build of '/nix/store/kx7sna6ccdxpvcv4r639bg8c9fb7g7mf-calibre-4.13.0.drv' failed

```
