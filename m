From: "SaDaNa2026" <SaDaNa2026@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pymupdf
Date: Tue, 29 Dec 2026 16:33:49 +0000
Message-ID: <609003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609003
X-GitHub-Login: SaDaNa2026
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Try building python3Packages.pymupdf via any method on x86_64-linux:

- Adding to configuration.nix on NixOS
- nix shell nixpkgs#python3Packages.pymupdf
- nix-shell -p python3Packages.pymupdf

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3jdzb721rg4sb1y6k08wjl9ha7914gqf-mupdf-1.28.5-source.tar.gz
source root is mupdf-1.28.5-source
setting SOURCE_DATE_EPOCH to timestamp 1790302316 of file "mupdf-1.28.5-source/thirdparty/tesseract.txt"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/xycl2b4j3hhi0i5477jxq47g3bcb40c5-fix-darwin-system-deps.patch
patching file Makefile
patching file Makerules
applying patch /nix/store/r77yzwgb3n8af344ni5ib1f8775bhirx-fix-cpp-build.patch
patching file scripts/wrap/cpp.py
Hunk #1 succeeded at 5545 (offset 950 lines).
applying patch /nix/store/4ga9856yfpj6n41r9zh4laqzqgfba8km-disable-autovenv.patch
patching file scripts/wrap/__main__.py
patching script interpreter paths in scripts/mupdfwrap.py
scripts/mupdfwrap.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/cinq4wr9wba73q8w8w9n12i6fcxfc7ww-python3-3.14.11-env/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./thirdparty/lcms2/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./thirdparty/libjpeg/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./thirdparty/lcms2/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./thirdparty/libjpeg/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./thirdparty/lcms2/ltmain.sh
./thirdparty/lcms2/configure
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash prefix=\$\(out\) shared=yes USE_SYSTEM_LIBS=yes PKG_CONFIG=/nix/store/9q4yhs04ai1nvsndx8mhx3w0izg3v05p-pkg-config-wrapper-0.29.2/bin/pkg-config USE>
    CC build/shared-release-barcode/source/tools/mutool.o
    CC build/shared-release-barcode/source/tools/muconvert.o
    CC build/shared-release-barcode/source/tools/mudraw.o
    CC build/shared-release-barcode/source/tools/murun.o
    CC build/shared-release-barcode/source/tools/mutrace.o
    CC build/shared-release-barcode/source/tools/mugrep.o
    CC build/shared-release-barcode/source/tools/mubar.o
    CC build/shared-release-barcode/source/tools/cmapdump.o
    CC build/shared-release-barcode/source/tools/pdfaudit.o
    CC build/shared-release-barcode/source/tools/pdfbake.o
    CC build/shared-release-barcode/source/tools/pdfclean.o
    CC build/shared-release-barcode/source/tools/pdfcreate.o
    CC build/shared-release-barcode/source/tools/pdfextract.o
    CC build/shared-release-barcode/source/tools/pdfinfo.o
    CC build/shared-release-barcode/source/tools/pdfmerge.o
    CC build/shared-release-barcode/source/tools/pdfpages.o
    CC build/shared-release-barcode/source/tools/pdfposter.o
    CC build/shared-release-barcode/source/tools/pdfrecolor.o
    CC build/shared-release-barcode/source/tools/pdfshow.o
    CC build/shared-release-barcode/source/tools/pdfsign.o
    CC build/shared-release-barcode/source/tools/pdftrim.o
    CC build/shared-release-barcode/source/fitz/archive.o
    CC build/shared-release-barcode/source/fitz/barcode.o
    CC build/shared-release-barcode/source/fitz/bbox-device.o
    CC build/shared-release-barcode/source/fitz/bidi-std.o
    CC build/shared-release-barcode/source/fitz/bidi.o
    CC build/shared-release-barcode/source/fitz/bitmap.o
    CC build/shared-release-barcode/source/fitz/brotli.o
    CC build/shared-release-barcode/source/fitz/buffer.o
    CC build/shared-release-barcode/source/fitz/color-fast.o
    CC build/shared-release-barcode/source/fitz/color-icc-create.o
    CC build/shared-release-barcode/source/fitz/color-lcms.o
    CC build/shared-release-barcode/source/fitz/colorspace.o
    CC build/shared-release-barcode/source/fitz/compress.o
    CC build/shared-release-barcode/source/fitz/compressed-buffer.o
    CC build/shared-release-barcode/source/fitz/context.o
    CC build/shared-release-barcode/source/fitz/crypt-aes.o
    CC build/shared-release-barcode/source/fitz/crypt-arc4.o
    CC build/shared-release-barcode/source/fitz/crypt-chacha20.o
    CC build/shared-release-barcode/source/fitz/crypt-md5.o
    CC build/shared-release-barcode/source/fitz/crypt-sha2.o
    CC build/shared-release-barcode/source/fitz/cull-device.o
    CC build/shared-release-barcode/source/fitz/deskew.o
    CC build/shared-release-barcode/source/fitz/device.o
    CC build/shared-release-barcode/source/fitz/directory.o
    CC build/shared-release-barcode/source/fitz/document-all.o
    CC build/shared-release-barcode/source/fitz/document.o
    CC build/shared-release-barcode/source/fitz/draw-affine.o
    CC build/shared-release-barcode/source/fitz/draw-blend.o
    CC build/shared-release-barcode/source/fitz/draw-device.o
    CC build/shared-release-barcode/source/fitz/draw-edge.o
    CC build/shared-release-barcode/source/fitz/draw-edgebuffer.o
    CC build/shared-release-barcode/source/fitz/draw-glyph.o
    CC build/shared-release-barcode/source/fitz/draw-mesh.o
    CC build/shared-release-barcode/source/fitz/draw-paint.o
    CC build/shared-release-barcode/source/fitz/draw-path.o
    CC build/shared-release-barcode/source/fitz/draw-rasterize.o
    CC build/shared-release-barcode/source/fitz/draw-scale-simple.o
    CC build/shared-release-barcode/source/fitz/draw-unpack.o
    CC build/shared-release-barcode/source/fitz/encode-basic.o
    CC build/shared-release-barcode/source/fitz/encode-fax.o
    CC build/shared-release-barcode/source/fitz/encode-jpx.o
    CC build/shared-release-barcode/source/fitz/encodings.o
    CC build/shared-release-barcode/source/fitz/error.o
    CC build/shared-release-barcode/source/fitz/filter-basic.o
    CC build/shared-release-barcode/source/fitz/filter-brotli.o
    CC build/shared-release-barcode/source/fitz/filter-dct.o
    CC build/shared-release-barcode/source/fitz/filter-fax.o
    CC build/shared-release-barcode/source/fitz/filter-flate.o
    CC build/shared-release-barcode/source/fitz/filter-jbig2.o
    CC build/shared-release-barcode/source/fitz/filter-leech.o
    CC build/shared-release-barcode/source/fitz/filter-lzw.o
    CC build/shared-release-barcode/source/fitz/filter-predict.o
    CC build/shared-release-barcode/source/fitz/filter-sgi.o
    CC build/shared-release-barcode/source/fitz/filter-thunder.o
    CC build/shared-release-barcode/source/fitz/font.o
    CC build/shared-release-barcode/source/fitz/ftoa.o
    CC build/shared-release-barcode/source/fitz/geometry.o
    CC build/shared-release-barcode/source/fitz/getopt.o
    CC build/shared-release-barcode/source/fitz/glyph.o
    CC build/shared-release-barcode/source/fitz/glyphbox.o
    CC build/shared-release-barcode/source/fitz/gz-doc.o
    CC build/shared-release-barcode/source/fitz/halftone.o
    CC build/shared-release-barcode/source/fitz/harfbuzz.o
    CC build/shared-release-barcode/source/fitz/hash.o
    CC build/shared-release-barcode/source/fitz/heap.o
    CC build/shared-release-barcode/source/fitz/hyphen.o
    CC build/shared-release-barcode/source/fitz/image.o
    CC build/shared-release-barcode/source/fitz/jmemcust.o
    CC build/shared-release-barcode/source/fitz/json.o
    CC build/shared-release-barcode/source/fitz/leptonica-wrap.o
    CC build/shared-release-barcode/source/fitz/link.o
    CC build/shared-release-barcode/source/fitz/list-device.o
    CC build/shared-release-barcode/source/fitz/load-bmp.o
    CC build/shared-release-barcode/source/fitz/load-gif.o
    CC build/shared-release-barcode/source/fitz/load-jbig2.o
    CC build/shared-release-barcode/source/fitz/load-jpeg.o
    CC build/shared-release-barcode/source/fitz/load-jpx.o
    CC build/shared-release-barcode/source/fitz/load-jxr.o
    CC build/shared-release-barcode/source/fitz/load-png.o
    CC build/shared-release-barcode/source/fitz/load-pnm.o
    CC build/shared-release-barcode/source/fitz/load-psd.o
    CC build/shared-release-barcode/source/fitz/load-tiff.o
    CC build/shared-release-barcode/source/fitz/log.o
    CC build/shared-release-barcode/source/fitz/memento.o
    CC build/shared-release-barcode/source/fitz/memory.o
    CC build/shared-release-barcode/source/fitz/noto.o
    CC build/shared-release-barcode/source/fitz/ocr-device.o
    CC build/shared-release-barcode/source/fitz/options.o
    CC build/shared-release-barcode/source/fitz/outline.o
    CC build/shared-release-barcode/source/fitz/output-cbz.o
    CC build/shared-release-barcode/source/fitz/output-csv.o
    CC build/shared-release-barcode/source/fitz/output-docx.o
    CC build/shared-release-barcode/source/fitz/output-jpeg.o
    CC build/shared-release-barcode/source/fitz/output-pcl.o
    CC build/shared-release-barcode/source/fitz/output-pclm.o
    CC build/shared-release-barcode/source/fitz/output-pdfocr.o
    CC build/shared-release-barcode/source/fitz/output-png.o
    CC build/shared-release-barcode/source/fitz/output-pnm.o
    CC build/shared-release-barcode/source/fitz/output-ps.o
    CC build/shared-release-barcode/source/fitz/output-psd.o
    CC build/shared-release-barcode/source/fitz/output-pwg.o
source/fitz/output-pdfocr.c: In function 'flush_words':
source/fitz/output-pdfocr.c:640:65: warning: 'size' may be used uninitialized [-Wmaybe-uninitialized]
  640 |                         scale = (word->bbox[2] - word->bbox[0]) / size / len * 200;
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
source/fitz/output-pdfocr.c:569:15: note: 'size' was declared here
  569 |         float size;
      |               ^~~~
    CC build/shared-release-barcode/source/fitz/output-svg.o
    CC build/shared-release-barcode/source/fitz/output.o
    CC build/shared-release-barcode/source/fitz/path.o
    CC build/shared-release-barcode/source/fitz/pixmap.o
    CC build/shared-release-barcode/source/fitz/pool.o
source/fitz/output.c: In function 'file_truncate':
source/fitz/output.c:212:31: warning: ignoring return value of 'ftruncate' declared with attribute 'warn_unused_result' [-Wunused-result]
  212 |                         (void)ftruncate(fileno(file), pos);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
    CC build/shared-release-barcode/source/fitz/printf.o
    CC build/shared-release-barcode/source/fitz/random.o
    CC build/shared-release-barcode/source/fitz/regexp.o
    CC build/shared-release-barcode/source/fitz/separation.o
    CC build/shared-release-barcode/source/fitz/shade.o
    CC build/shared-release-barcode/source/fitz/skew.o
    CC build/shared-release-barcode/source/fitz/stext-boxer.o
    CC build/shared-release-barcode/source/fitz/stext-classify.o
    CC build/shared-release-barcode/source/fitz/stext-device.o
    CC build/shared-release-barcode/source/fitz/stext-iterator.o
    CC build/shared-release-barcode/source/fitz/stext-output.o
    CC build/shared-release-barcode/source/fitz/stext-para.o
    CC build/shared-release-barcode/source/fitz/stext-raft.o
    CC build/shared-release-barcode/source/fitz/stext-search.o
    CC build/shared-release-barcode/source/fitz/stext-table.o
    CC build/shared-release-barcode/source/fitz/store.o
    CC build/shared-release-barcode/source/fitz/stream-open.o
    CC build/shared-release-barcode/source/fitz/stream-read.o
    CC build/shared-release-barcode/source/fitz/string.o
    CC build/shared-release-barcode/source/fitz/strtof.o
    CC build/shared-release-barcode/source/fitz/subset-cff.o
    CC build/shared-release-barcode/source/fitz/subset-ttf.o
    CC build/shared-release-barcode/source/fitz/svg-device.o
    CC build/shared-release-barcode/source/fitz/test-device.o
    CC build/shared-release-barcode/source/fitz/text-decoder.o
    CC build/shared-release-barcode/source/fitz/text.o
    CC build/shared-release-barcode/source/fitz/time.o
    CC build/shared-release-barcode/source/fitz/trace-device.o
    CC build/shared-release-barcode/source/fitz/track-usage.o
    CC build/shared-release-barcode/source/fitz/transition.o
    CC build/shared-release-barcode/source/fitz/tree.o
    CC build/shared-release-barcode/source/fitz/ucdn.o
    CC build/shared-release-barcode/source/fitz/uncfb.o
    CC build/shared-release-barcode/source/fitz/unlibarchive.o
    CC build/shared-release-barcode/source/fitz/untar.o
    CC build/shared-release-barcode/source/fitz/unzip.o
    CC build/shared-release-barcode/source/fitz/util.o
    CC build/shared-release-barcode/source/fitz/warp.o
    CC build/shared-release-barcode/source/fitz/writer.o
    CC build/shared-release-barcode/source/fitz/xml-write.o
    CC build/shared-release-barcode/source/fitz/xml.o
    CC build/shared-release-barcode/source/fitz/xmltext-device.o
    CC build/shared-release-barcode/source/fitz/zip.o
    CXX build/shared-release-barcode/source/fitz/tessocr.o
source/fitz/xml.c: In function 'xml_from_gumbo':
source/fitz/xml.c:1167:9: warning: enumeration value 'GUMBO_NODE_PROCESSING_INSTRUCTION' not handled in switch [-Wswitch]
 1167 |         switch (node->type)
      |         ^~~~~~
    CXX build/shared-release-barcode/source/fitz/zxingbarcode.o
    CC build/shared-release-barcode/source/pdf/pdf-af.o
    CC build/shared-release-barcode/source/pdf/pdf-annot.o
    CC build/shared-release-barcode/source/pdf/pdf-appearance.o
    CC build/shared-release-barcode/source/pdf/pdf-clean-file.o
    CC build/shared-release-barcode/source/pdf/pdf-clean.o
    CC build/shared-release-barcode/source/pdf/pdf-cmap-load.o
    CC build/shared-release-barcode/source/pdf/pdf-cmap-parse.o
    CC build/shared-release-barcode/source/pdf/pdf-cmap.o
    CC build/shared-release-barcode/source/pdf/pdf-colorspace.o
    CC build/shared-release-barcode/source/pdf/pdf-crypt.o
    CC build/shared-release-barcode/source/pdf/pdf-device.o
    CC build/shared-release-barcode/source/pdf/pdf-event.o
    CC build/shared-release-barcode/source/pdf/pdf-font-add.o
    CC build/shared-release-barcode/source/pdf/pdf-font.o
    CC build/shared-release-barcode/source/pdf/pdf-form.o
    CC build/shared-release-barcode/source/pdf/pdf-function.o
    CC build/shared-release-barcode/source/pdf/pdf-graft.o
In file included from thirdparty/zxing-cpp/core/src/Quadrilateral.h:8,
                 from thirdparty/zxing-cpp/core/src/Barcode.h:16,
                 from thirdparty/zxing-cpp/core/src/ReadBarcode.h:10,
                 from source/fitz/zxingbarcode.cpp:31:
thirdparty/zxing-cpp/core/src/Point.h: In constructor 'constexpr ZXing::PointT<T>::PointT(T, T)':
thirdparty/zxing-cpp/core/src/Point.h:20:33: warning: declaration of 'y' shadows a member of 'ZXing::PointT<T>' [-Wshadow]
   20 |         constexpr PointT(T x, T y) : x(x), y(y) {}
      |                               ~~^
thirdparty/zxing-cpp/core/src/Point.h:17:18: note: shadowed declaration is here
   17 |         T x = 0, y = 0;
      |                  ^
thirdparty/zxing-cpp/core/src/Point.h:20:28: warning: declaration of 'x' shadows a member of 'ZXing::PointT<T>' [-Wshadow]
   20 |         constexpr PointT(T x, T y) : x(x), y(y) {}
      |                          ~~^
thirdparty/zxing-cpp/core/src/Point.h:17:11: note: shadowed declaration is here
   17 |         T x = 0, y = 0;
      |           ^
    CC build/shared-release-barcode/source/pdf/pdf-image-rewriter.o
    CC build/shared-release-barcode/source/pdf/pdf-image.o
    CC build/shared-release-barcode/source/pdf/pdf-interpret.o
    CC build/shared-release-barcode/source/pdf/pdf-js.o
    CC build/shared-release-barcode/source/pdf/pdf-label.o
    CC build/shared-release-barcode/source/pdf/pdf-layer.o
    CC build/shared-release-barcode/source/pdf/pdf-layout.o
    CC build/shared-release-barcode/source/pdf/pdf-lex.o
    CC build/shared-release-barcode/source/pdf/pdf-link.o
    CC build/shared-release-barcode/source/pdf/pdf-metrics.o
    CC build/shared-release-barcode/source/pdf/pdf-nametree.o
    CC build/shared-release-barcode/source/pdf/pdf-object.o
    CC build/shared-release-barcode/source/pdf/pdf-op-buffer.o
    CC build/shared-release-barcode/source/pdf/pdf-op-color.o
    CC build/shared-release-barcode/source/pdf/pdf-op-filter.o
    CC build/shared-release-barcode/source/pdf/pdf-op-run.o
    CC build/shared-release-barcode/source/pdf/pdf-op-vectorize.o
    CC build/shared-release-barcode/source/pdf/pdf-outline.o
    CC build/shared-release-barcode/source/pdf/pdf-page.o
    CC build/shared-release-barcode/source/pdf/pdf-parse.o
    CC build/shared-release-barcode/source/pdf/pdf-pattern.o
    CC build/shared-release-barcode/source/pdf/pdf-recolor.o
    CC build/shared-release-barcode/source/pdf/pdf-repair.o
    CC build/shared-release-barcode/source/pdf/pdf-resources.o
    CC build/shared-release-barcode/source/pdf/pdf-run.o
    CC build/shared-release-barcode/source/pdf/pdf-shade-recolor.o
    CC build/shared-release-barcode/source/pdf/pdf-shade.o
    CC build/shared-release-barcode/source/pdf/pdf-signature.o
    CC build/shared-release-barcode/source/pdf/pdf-store.o
    CC build/shared-release-barcode/source/pdf/pdf-stream.o
    CC build/shared-release-barcode/source/pdf/pdf-struct.o
    CC build/shared-release-barcode/source/pdf/pdf-subset.o
    CC build/shared-release-barcode/source/pdf/pdf-type3.o
    CC build/shared-release-barcode/source/pdf/pdf-unicode.o
    CC build/shared-release-barcode/source/pdf/pdf-util.o
    CC build/shared-release-barcode/source/pdf/pdf-write.o
    CC build/shared-release-barcode/source/pdf/pdf-xobject.o
    CC build/shared-release-barcode/source/pdf/pdf-xref.o
    CC build/shared-release-barcode/source/pdf/pdf-zugferd.o
    CC build/shared-release-barcode/source/xps/xps-common.o
    CC build/shared-release-barcode/source/xps/xps-doc.o
    CC build/shared-release-barcode/source/xps/xps-glyphs.o
    CC build/shared-release-barcode/source/xps/xps-gradient.o
    CC build/shared-release-barcode/source/xps/xps-image.o
    CC build/shared-release-barcode/source/xps/xps-link.o
    CC build/shared-release-barcode/source/xps/xps-outline.o
    CC build/shared-release-barcode/source/xps/xps-path.o
    CC build/shared-release-barcode/source/xps/xps-resource.o
    CC build/shared-release-barcode/source/xps/xps-tile.o
    CC build/shared-release-barcode/source/xps/xps-util.o
    CC build/shared-release-barcode/source/xps/xps-zip.o
    CC build/shared-release-barcode/source/svg/svg-color.o
    CC build/shared-release-barcode/source/svg/svg-doc.o
    CC build/shared-release-barcode/source/svg/svg-parse.o
    CC build/shared-release-barcode/source/svg/svg-run.o
    CC build/shared-release-barcode/source/html/css-apply.o
    CC build/shared-release-barcode/source/html/css-parse.o
    CC build/shared-release-barcode/source/html/epub-doc.o
    CC build/shared-release-barcode/source/html/html-doc.o
    CC build/shared-release-barcode/source/html/html-font.o
    CC build/shared-release-barcode/source/html/html-layout.o
    CC build/shared-release-barcode/source/html/html-outline.o
    CC build/shared-release-barcode/source/html/html-parse.o
    CC build/shared-release-barcode/source/html/md.o
    CC build/shared-release-barcode/source/html/mobi.o
    CC build/shared-release-barcode/source/html/office.o
    CC build/shared-release-barcode/source/html/story-writer.o
    CC build/shared-release-barcode/source/html/txt.o
    CC build/shared-release-barcode/source/html/xml-dom.o
    CC build/shared-release-barcode/source/reflow/reflow-doc.o
    CC build/shared-release-barcode/source/cbz/mucbz.o
    CC build/shared-release-barcode/source/cbz/muimg.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/Dingbats.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusBoxes-Regular.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusMonoPS-Bold.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusMonoPS-BoldItalic.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusMonoPS-Italic.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusMonoPS-Regular.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusRoman-Bold.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusRoman-BoldItalic.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusRoman-Italic.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusRoman-Regular.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusSans-Bold.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusSans-BoldItalic.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusSans-Italic.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/NimbusSans-Regular.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/urw/StandardSymbolsPS.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/han/SourceHanSerif-Regular.ttc.o
    OBJCOPY build/shared-release-barcode/resources/fonts/droid/DroidSansFallbackFull.ttf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/droid/DroidSansFallback.ttf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoMusic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoNaskhArabic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoNastaliqUrdu-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSans-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansAdlam-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansAnatolianHieroglyphs-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansAvestan-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansBamum-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansBassaVah-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansBatak-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansBhaiksuki-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansBrahmi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansBuginese-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansBuhid-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansCanadianAboriginal-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansCarian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansCaucasianAlbanian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansChakma-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansCham-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansCherokee-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansChorasmian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansCoptic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansCuneiform-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansCypriot-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansCyproMinoan-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansDeseret-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansDuployan-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansEgyptianHieroglyphs-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansElbasan-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansElymaic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansGlagolitic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansGothic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansGunjalaGondi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansHanifiRohingya-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansHanunoo-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansHatran-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansImperialAramaic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansInscriptionalPahlavi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansInscriptionalParthian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansJavanese-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansKaithi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansKawi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansKayahLi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansKharoshthi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansKhudawadi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansLepcha-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansLimbu-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansLinearA-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansLinearB-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansLisu-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansLycian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansLydian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMahajani-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMandaic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansManichaean-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMarchen-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMasaramGondi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMath-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMedefaidrin-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMeeteiMayek-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMendeKikakui-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMeroitic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMiao-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansModi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMongolian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMro-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansMultani-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansNabataean-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansNKo-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansNagMundari-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansNandinagari-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansNewTaiLue-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansNewa-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansNushu-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOgham-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOlChiki-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOldHungarian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOldItalic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOldNorthArabian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOldPermic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOldPersian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOldSogdian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOldSouthArabian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOldTurkic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOsage-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansOsmanya-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansPahawhHmong-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansPalmyrene-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansPauCinHau-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansPhagsPa-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansPhoenician-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansPsalterPahlavi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansRejang-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansRunic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSamaritan-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSaurashtra-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSharada-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansShavian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSiddham-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSignWriting-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSogdian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSoraSompeng-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSoyombo-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSundanese-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSunuwar-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSylotiNagri-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSymbols-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSymbols2-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansSyriac-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansTagalog-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansTagbanwa-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansTaiLe-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansTaiTham-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansTaiViet-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansTakri-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansTangsa-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansThaana-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansTifinagh-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansTirhuta-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansUgaritic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansVai-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansWancho-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansWarangCiti-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansYi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSansZanabazarSquare-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerif-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifAhom-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifArmenian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifBalinese-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifBengali-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifDevanagari-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifDivesAkuru-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifDogra-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifEthiopic-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifGeorgian-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifGrantha-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifGujarati-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifGurmukhi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifHebrew-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifKannada-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifKhitanSmallScript-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifKhmer-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifKhojki-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifLao-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifMakasar-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifMalayalam-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifMyanmar-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifNyiakengPuachueHmong-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifOldUyghur-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifOriya-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifSinhala-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifTamil-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifTangut-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifTelugu-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifThai-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifTibetan-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifToto-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifVithkuqi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoSerifYezidi-Regular.otf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/noto/NotoEmoji-Regular.ttf.o
    OBJCOPY build/shared-release-barcode/resources/fonts/sil/CharisSIL-BoldItalic.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/sil/CharisSIL-Bold.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/sil/CharisSIL-Italic.cff.o
    OBJCOPY build/shared-release-barcode/resources/fonts/sil/CharisSIL.cff.o
    OBJCOPY build/shared-release-barcode/resources/hyphen/hyph-all.zip.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/arena.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/blocks.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/buffer.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/cmark.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/cmark_ctype.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/footnotes.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/houdini_href_e.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/houdini_html_e.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/houdini_html_u.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/html.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/inlines.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/iterator.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/linked_list.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/map.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/node.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/plugin.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/references.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/registry.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/scanners.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/syntax_extension.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/src/utf8.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/extensions/autolink.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/extensions/core-extensions.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/extensions/ext_scanners.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/extensions/strikethrough.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/extensions/table.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/extensions/tagfilter.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/extensions/tasklist.o
    CC build/shared-release-barcode/thirdparty/cmark-gfm/extensions/autoheaderid.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsalpha.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmscam02.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmscgats.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmscnvrt.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmserr.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsgamma.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsgmt.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmshalf.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsintrp.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsio0.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsio1.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmslut.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsmd5.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsmtrx.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsnamed.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsopt.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmspack.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmspcs.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsplugin.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsps2.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmssamp.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmssm.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmstypes.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsvirt.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmswtpnt.o
    CC build/shared-release-barcode/thirdparty/lcms2/src/cmsxform.o
    CC build/shared-release-barcode/thirdparty/mujs/one.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/aztec/AZDecoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/aztec/AZDetector.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/aztec/AZEncoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/aztec/AZHighLevelEncoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/aztec/AZReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/aztec/AZToken.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/aztec/AZWriter.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/Barcode.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/BarcodeFormat.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/BinaryBitmap.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/BitArray.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/BitMatrix.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/BitMatrixIO.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/BitSource.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/CharacterSet.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/ConcentricFinder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/Content.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/datamatrix/DMBitLayout.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/datamatrix/DMDataBlock.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/datamatrix/DMDecoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/datamatrix/DMDetector.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/datamatrix/DMECEncoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/datamatrix/DMHighLevelEncoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/datamatrix/DMReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/datamatrix/DMSymbolInfo.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/datamatrix/DMVersion.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/datamatrix/DMWriter.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/DecodeHints.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/ECI.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/Error.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/GenericGF.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/GenericGFPoly.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/GlobalHistogramBinarizer.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/GridSampler.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/GTIN.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/HRI.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/HybridBinarizer.o
    CC build/shared-release-barcode/thirdparty/zxing-cpp/core/src/libzueci/zueci.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/maxicode/MCBitMatrixParser.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/maxicode/MCDecoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/maxicode/MCReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/MultiFormatReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/MultiFormatWriter.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODCodabarReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODCodabarWriter.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODCode128Patterns.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODCode128Reader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODCode128Writer.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODCode39Reader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODCode39Writer.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODCode93Reader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODCode93Writer.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODDataBarCommon.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODDataBarExpandedBitDecoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODDataBarExpandedReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODDataBarLimitedReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODDataBarReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODDXFilmEdgeReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODEAN13Writer.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODEAN8Writer.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODITFReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODITFWriter.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODMultiUPCEANReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODUPCAWriter.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODUPCEANCommon.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODUPCEWriter.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/oned/ODWriterHelper.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFBarcodeValue.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFBoundingBox.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFCodewordDecoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFDecoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFDetectionResult.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFDetectionResultColumn.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFDetector.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFEncoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFHighLevelEncoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFModulusGF.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFModulusPoly.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFScanningDecoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/PDFWriter.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/pdf417/ZXBigInteger.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/PerspectiveTransform.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRBitMatrixParser.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRCodecMode.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRDataBlock.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRDecoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRDetector.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QREncoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRErrorCorrectionLevel.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRFormatInformation.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRMaskUtil.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRMatrixUtil.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRReader.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRVersion.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/qrcode/QRWriter.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/ReadBarcode.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/ReedSolomonDecoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/ReedSolomonEncoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/ResultPoint.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/TextDecoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/TextEncoder.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/TextUtfEncoding.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/Utf.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/WhiteRectDetector.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/WriteBarcode.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/ZXingC.o
    CXX build/shared-release-barcode/thirdparty/zxing-cpp/core/src/ZXingCpp.o
    CC build/shared-release-barcode/thirdparty/zint/backend/2of5.o
    CC build/shared-release-barcode/thirdparty/zint/backend/auspost.o
    CC build/shared-release-barcode/thirdparty/zint/backend/aztec.o
    CC build/shared-release-barcode/thirdparty/zint/backend/bc412.o
    CC build/shared-release-barcode/thirdparty/zint/backend/bmp.o
    CC build/shared-release-barcode/thirdparty/zint/backend/codablock.o
    CC build/shared-release-barcode/thirdparty/zint/backend/code.o
    CC build/shared-release-barcode/thirdparty/zint/backend/code1.o
    CC build/shared-release-barcode/thirdparty/zint/backend/code128.o
    CC build/shared-release-barcode/thirdparty/zint/backend/code16k.o
    CC build/shared-release-barcode/thirdparty/zint/backend/code49.o
    CC build/shared-release-barcode/thirdparty/zint/backend/common.o
    CC build/shared-release-barcode/thirdparty/zint/backend/composite.o
    CC build/shared-release-barcode/thirdparty/zint/backend/dllversion.o
    CC build/shared-release-barcode/thirdparty/zint/backend/dmatrix.o
    CC build/shared-release-barcode/thirdparty/zint/backend/dotcode.o
    CC build/shared-release-barcode/thirdparty/zint/backend/dxfilmedge.o
    CC build/shared-release-barcode/thirdparty/zint/backend/eci.o
    CC build/shared-release-barcode/thirdparty/zint/backend/emf.o
    CC build/shared-release-barcode/thirdparty/zint/backend/filemem.o
    CC build/shared-release-barcode/thirdparty/zint/backend/general_field.o
    CC build/shared-release-barcode/thirdparty/zint/backend/gif.o
    CC build/shared-release-barcode/thirdparty/zint/backend/gridmtx.o
    CC build/shared-release-barcode/thirdparty/zint/backend/gs1.o
    CC build/shared-release-barcode/thirdparty/zint/backend/hanxin.o
    CC build/shared-release-barcode/thirdparty/zint/backend/imail.o
    CC build/shared-release-barcode/thirdparty/zint/backend/large.o
    CC build/shared-release-barcode/thirdparty/zint/backend/library.o
    CC build/shared-release-barcode/thirdparty/zint/backend/mailmark.o
    CC build/shared-release-barcode/thirdparty/zint/backend/maxicode.o
    CC build/shared-release-barcode/thirdparty/zint/backend/medical.o
    CC build/shared-release-barcode/thirdparty/zint/backend/output.o
    CC build/shared-release-barcode/thirdparty/zint/backend/pcx.o
thirdparty/zint/backend/output.c: In function 'out_fopen':
thirdparty/zint/backend/output.c:969:24: warning: initialization discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
  969 |         char *dirend = strrchr(filename, '/');
      |                        ^~~~~~~
    CC build/shared-release-barcode/thirdparty/zint/backend/pdf417.o
    CC build/shared-release-barcode/thirdparty/zint/backend/plessey.o
    CC build/shared-release-barcode/thirdparty/zint/backend/png.o
    CC build/shared-release-barcode/thirdparty/zint/backend/postal.o
    CC build/shared-release-barcode/thirdparty/zint/backend/ps.o
    CC build/shared-release-barcode/thirdparty/zint/backend/qr.o
In function 'msi_plessey_mod1010',
    inlined from 'msi_plessey' at thirdparty/zint/backend/plessey.c:341:21:
thirdparty/zint/backend/plessey.c:212:22: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
  212 |     temp[length + 1] = msi_check_digit_mod10(temp, length + 1);
      |     ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
thirdparty/zint/backend/plessey.c: In function 'msi_plessey':
thirdparty/zint/backend/plessey.c:206:19: note: at offset -2147483647 into destination object 'temp' of size 95
  206 |     unsigned char temp[92 + 2 + 1];
      |                   ^~~~
In function 'msi_plessey_mod1010',
    inlined from 'msi_plessey' at thirdparty/zint/backend/plessey.c:341:21:
thirdparty/zint/backend/plessey.c:213:22: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
  213 |     temp[length + 2] = '\0';
      |     ~~~~~~~~~~~~~~~~~^~~~~~
thirdparty/zint/backend/plessey.c: In function 'msi_plessey':
thirdparty/zint/backend/plessey.c:206:19: note: at offset -2147483646 into destination object 'temp' of size 95
  206 |     unsigned char temp[92 + 2 + 1];
      |                   ^~~~
    CC build/shared-release-barcode/thirdparty/zint/backend/raster.o
    CC build/shared-release-barcode/thirdparty/zint/backend/reedsol.o
    CC build/shared-release-barcode/thirdparty/zint/backend/rss.o
    CC build/shared-release-barcode/thirdparty/zint/backend/svg.o
    CC build/shared-release-barcode/thirdparty/zint/backend/telepen.o
    CC build/shared-release-barcode/thirdparty/zint/backend/tif.o
    CC build/shared-release-barcode/thirdparty/zint/backend/ultra.o
    CC build/shared-release-barcode/thirdparty/zint/backend/ultra.o
    CC build/shared-release-barcode/thirdparty/zint/backend/mailmark.o
    CC build/shared-release-barcode/thirdparty/zint/backend/maxicode.o
    CC build/shared-release-barcode/thirdparty/zint/backend/medical.o
    CC build/shared-release-barcode/thirdparty/zint/backend/output.o
    CC build/shared-release-barcode/thirdparty/zint/backend/pcx.o
thirdparty/zint/backend/output.c: In function 'out_fopen':
thirdparty/zint/backend/output.c:969:24: warning: initialization discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
  969 |         char *dirend = strrchr(filename, '/');
      |                        ^~~~~~~
    CC build/shared-release-barcode/thirdparty/zint/backend/pdf417.o
    CC build/shared-release-barcode/thirdparty/zint/backend/plessey.o
    CC build/shared-release-barcode/thirdparty/zint/backend/png.o
    CC build/shared-release-barcode/thirdparty/zint/backend/postal.o
    CC build/shared-release-barcode/thirdparty/zint/backend/ps.o
    CC build/shared-release-barcode/thirdparty/zint/backend/qr.o
In function 'msi_plessey_mod1010',
    inlined from 'msi_plessey' at thirdparty/zint/backend/plessey.c:341:21:
thirdparty/zint/backend/plessey.c:212:22: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
  212 |     temp[length + 1] = msi_check_digit_mod10(temp, length + 1);
      |     ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
thirdparty/zint/backend/plessey.c: In function 'msi_plessey':
thirdparty/zint/backend/plessey.c:206:19: note: at offset -2147483647 into destination object 'temp' of size 95
  206 |     unsigned char temp[92 + 2 + 1];
      |                   ^~~~
In function 'msi_plessey_mod1010',
    inlined from 'msi_plessey' at thirdparty/zint/backend/plessey.c:341:21:
thirdparty/zint/backend/plessey.c:213:22: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
  213 |     temp[length + 2] = '\0';
      |     ~~~~~~~~~~~~~~~~~^~~~~~
thirdparty/zint/backend/plessey.c: In function 'msi_plessey':
thirdparty/zint/backend/plessey.c:206:19: note: at offset -2147483646 into destination object 'temp' of size 95
  206 |     unsigned char temp[92 + 2 + 1];
      |                   ^~~~
    CC build/shared-release-barcode/thirdparty/zint/backend/raster.o
    CC build/shared-release-barcode/thirdparty/zint/backend/reedsol.o
    CC build/shared-release-barcode/thirdparty/zint/backend/rss.o
    CC build/shared-release-barcode/thirdparty/zint/backend/svg.o
    CC build/shared-release-barcode/thirdparty/zint/backend/telepen.o
    CC build/shared-release-barcode/thirdparty/zint/backend/tif.o
    CC build/shared-release-barcode/thirdparty/zint/backend/ultra.o
    CC build/shared-release-barcode/thirdparty/zint/backend/upcean.o
    CC build/shared-release-barcode/thirdparty/zint/backend/vector.o
    CC build/shared-release-barcode/thirdparty/extract/src/alloc.o
    CC build/shared-release-barcode/thirdparty/extract/src/astring.o
    CC build/shared-release-barcode/thirdparty/extract/src/boxer.o
    CC build/shared-release-barcode/thirdparty/extract/src/buffer.o
    CC build/shared-release-barcode/thirdparty/extract/src/document.o
    CC build/shared-release-barcode/thirdparty/extract/src/docx.o
    CC build/shared-release-barcode/thirdparty/extract/src/docx_template.o
    CC build/shared-release-barcode/thirdparty/extract/src/extract.o
    CC build/shared-release-barcode/thirdparty/extract/src/join.o
    CC build/shared-release-barcode/thirdparty/extract/src/json.o
    CC build/shared-release-barcode/thirdparty/extract/src/mem.o
    CC build/shared-release-barcode/thirdparty/extract/src/html.o
    CC build/shared-release-barcode/thirdparty/extract/src/odt.o
    CC build/shared-release-barcode/thirdparty/extract/src/odt_template.o
    CC build/shared-release-barcode/thirdparty/extract/src/outf.o
    CC build/shared-release-barcode/thirdparty/extract/src/rect.o
    CC build/shared-release-barcode/thirdparty/extract/src/sys.o
    CC build/shared-release-barcode/thirdparty/extract/src/text.o
    CC build/shared-release-barcode/thirdparty/extract/src/xml.o
    CC build/shared-release-barcode/thirdparty/extract/src/zip.o
    CC build/shared-release-barcode/source/helpers/pkcs7/pkcs7-openssl.o
    CC build/shared-release-barcode/source/helpers/mu-threads/mu-threads.o
    CC build/shared-release-barcode/platform/gl/gl-annotate.o
    CC build/shared-release-barcode/platform/gl/gl-file.o
    CC build/shared-release-barcode/platform/gl/gl-font.o
    CC build/shared-release-barcode/platform/gl/gl-form.o
    CC build/shared-release-barcode/platform/gl/gl-input.o
    CC build/shared-release-barcode/platform/gl/gl-main.o
    CC build/shared-release-barcode/platform/gl/gl-ui.o
    CC build/shared-release-barcode/platform/gl/gl-win32.o
    CC build/shared-release-barcode/platform/x11/pdfapp.o
    CC build/shared-release-barcode/platform/x11/x11_main.o
    CC build/shared-release-barcode/platform/x11/x11_image.o
    AR build/shared-release-barcode/libmupdf-threads.a
    AR build/shared-release-barcode/libmupdf-pkcs7.a
    RANLIB build/shared-release-barcode/libmupdf-threads.a
    RANLIB build/shared-release-barcode/libmupdf-pkcs7.a
    LINK_SO build/shared-release-barcode/libmupdf.so.28.5
    SYMLINK build/shared-release-barcode/libmupdf.so
    LINK build/shared-release-barcode/mutool
    LINK build/shared-release-barcode/mupdf-x11
    LINK build/shared-release-barcode/mupdf-gl
(+0.0s): state.py:344:set_dir_so: self.Py_LIMITED_API=None
(+0.1s): -d: state.py:344:set_dir_so: self.Py_LIMITED_API=None
(+0.1s): -b: __main__.py:1511:build: Setting compiler to os.environ["CXX"]='g++'.
(+0.1s): -b: 0: __main__.py:1289:build_0: Generating C++ source code ...
(+0.1s): -b: 0: cpp.py:5402:close: File updated: platform/c++/include/mupdf/extra.h
(+0.1s): -b: 0: cpp.py:5402:close: File updated: platform/c++/implementation/extra.cpp
(+0.1s): -b: 0: cpp.py:5795:cpp_source: Creating wrapper functions...
Traceback (most recent call last):
    scripts/mupdfwrap.py:6:<module>(): wrap.__main__.main()
    scripts/wrap/__main__.py:3143:main(): jlib.exception_info()
    ^except raise:
    scripts/wrap/__main__.py:3141:main(): main2()
    scripts/wrap/__main__.py:2499:main2(): build( build_dirs, swig_command, args, vs_upgrade, make_command)
    scripts/wrap/__main__.py:1636:build(): build_0(
    scripts/wrap/__main__.py:1312:build_0(): cpp.cpp_source(
    scripts/wrap/cpp.py:5796:cpp_source(): make_function_wrappers(
    scripts/wrap/cpp.py:2369:make_function_wrappers(): function_wrapper_class_aware(
    scripts/wrap/cpp.py:3625:function_wrapper_class_aware(): function_wrapper_class_aware_body(
    scripts/wrap/cpp.py:3162:function_wrapper_class_aware_body(): if wrap_return in ('pointer', 'const pointer') and parse.has_refs( tu, return_cursor.type):
    scripts/wrap/parse.py:341:has_refs(): assert ret, (
AssertionError: fz_pixmap has fz_keep_pixmap() but have not found size/location of .refs member. type_.spelling='fz_pixmap' base_type_cursor.spelling='fz_pixmap': include/mupdf/fitz/color.h:50
```
### Additional context

I ran into this issue when trying to install Newelle on my NixOS system, which needs this library somewhere down the dependency chain.
The issue seems to lie in the newest python314 version, if the "python" parameter is overriden to use the stable channel's python314, pymupdf builds.

### System metadata

NixOS system:

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0, NixOS, 27.05 (Axolotl), 27.05.20261226.08188e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/g0d5ssnzkmilzbgshczxfd94vfh7cpza-source`

CachyOS with Nix package manager:

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0-6-cachyos, CachyOS Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.1`
 - nixpkgs: `not found`

### Notify maintainers

@sarahec
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609003
