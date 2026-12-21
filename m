From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract5: 5.5.5 -> 5.5.6
Date: Mon, 21 Dec 2026 16:25:22 +0000
Message-ID: <605088.c7918970896@nixpkgs.nixlore.dev>
In-Reply-To: <605088@nixpkgs.nixlore.dev>
References: <605088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605088#issuecomment-7918970896
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605088`
Commit: `c03287fe584d2238ab8d45d3b31756f48a8c0788`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 3 packages failed to build:

- scantpaper
- rayforge
- weblate

  ✅ 97 packages built:

- liteparse
- mcomix
- invoice2data
- cardimpose
- ocrodjvu
- miro
- lue
- pdfsandwich
- perlPackages.ImageOCRTesseract (perl5Packages.ImageOCRTesseract)
- pgsrip
- cosmic-reader
- durden-wrapped
- prio-wrapped
- linux-enable-ir-emitter
- apvlv
- ccextractor
- gradia
- crow-translate
- censor
- pipeworld-wrapped
- ocrmypdf
- plakativ
- python313Packages.cardimpose
- arcan-wrapped
- cat9-wrapped
- kcc
- arcan-all-wrapped
- kdePackages.spectacle
- arcan
- kdePackages.skanpage
- fastflix
- gimagereader
- python313Packages.pymupdf
- python313Packages.pymupdf4llm
- python313Packages.pytesseract
- browsr
- howdy
- python313Packages.pgsrip
- python314Packages.cardimpose
- python313Packages.tesserocr
- python313Packages.ocrmypdf
- gimagereader-qt
- python313Packages.videocr
- python313Packages.pdf2docx
- almanah
- pdf-mcp
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pytesseract
- python314Packages.llm-fragments-pdf
- python313Packages.opencv4Full
- python314Packages.tesserocr
- python314Packages.pgsrip
- python314Packages.pdf2docx
- python313Packages.llm-fragments-pdf
- python314Packages.videocr
- python314Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images
- spamassassin
- termpdfpy
- tesseract (tesseract5)
- textsnatcher
- tika
- python314Packages.opencv4Full
- python313Packages.llama-index-readers-file
- python314Packages.llama-index-readers-file
- whisp
- python314Packages.svgdigitizer
- wlr-utils
- tdarr
- python313Packages.pytikz-allefeld
- libretranslate
- python313Packages.llama-index-readers-s3
- waytator
- python314Packages.llama-index-readers-s3
- python314Packages.pytikz-allefeld
- rlama
- python314Packages.layoutparser
- xarcan
- evolution
- python314Packages.ocrmypdf
- gnome-frog
- python313Packages.svgdigitizer
- evolutionWithPlugins
- komikku
- python313Packages.layoutparser
- python314Packages.unstructured-inference
- evolution-ews
- python314Packages.libretranslate
- python314Packages.argos-translate-files
- python313Packages.argos-translate-files
- python313Packages.libretranslate
- newelle
- typ2docx
- python313Packages.unstructured-inference
- paperless-ngx
- unstructured-api

---

Error logs: `x86_64-linux`

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.10-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.94%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 836 warnings in 274.85s (0:04:34) =</pre>

rayforge
<pre>        scan_state = ops.state(flipped_scan_idx)
        assert scan_state is not None
        assert scan_state.power == pytest.approx(0.66)
        assert scan_state.feed_rate == pytest.approx(2000)

        # Verify the geometry and power values were flipped correctly
&gt;       assert ops.endpoint(move_idx) == pytest.approx(end_pt_overscan)
E       assert (35.0, 10.0, 0.0) == approx((15.0 ....0 ± 1.0e-12))
E
E         comparison failed. Mismatched elements: 1 / 3:
E         Max absolute difference: 20.0
E         Max relative difference: 0.5714285714285714
E         Index | Obtained | Expected
E         0     | 35.0     | 15.0 ± 1.5e-05

rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py:750: AssertionError
=========================== short test summary info ============================
FAILED rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py::test_run_optimization_with_unsplit_scanline - assert 10.0 == 0.0 ± 1.0e-12
FAILED rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py::test_run_optimization_with_overscan_and_flip_preserves_state - assert (35.0, 10.0, 0.0) == approx((15.0 ....0 ± 1.0e-12))
========== 2 failed, 6699 passed, 877 deselected in 169.70s (0:02:49) ==========</pre>

weblate
<pre>ERROR weblate/wladmin/tests.py::AdminTest::test_report - RuntimeWarning: Normally Django will use a connection to the &#x27;postgres&#x27; dat...
ERROR weblate/trans/tests/test_selenium.py::SeleniumTests::test_dashboard_wide_tables - RuntimeWarning: Normally Django will use a connection to the &#x27;postgres&#x27; dat...
ERROR weblate/utils/tests/test_checks.py::CeleryQueueTest::test_past - RuntimeWarning: Normally Django will use a connection to the &#x27;postgres&#x27; dat...
ERROR weblate/utils/tests/test_checks.py::CeleryQueueTest::test_current - RuntimeWarning: Normally Django will use a connection to the &#x27;postgres&#x27; dat...
ERROR weblate/utils/tests/test_checks.py::CeleryQueueTest::test_cleanup - RuntimeWarning: Normally Django will use a connection to the &#x27;postgres&#x27; dat...
ERROR weblate/utils/tests/test_checks.py::CeleryQueueTest::test_empty - RuntimeWarning: Normally Django will use a connection to the &#x27;postgres&#x27; dat...
ERROR weblate/utils/tests/test_checks.py::CeleryQueueTest::test_trigger - RuntimeWarning: Normally Django will use a connection to the &#x27;postgres&#x27; dat...
ERROR weblate/utils/tests/test_checks.py::CeleryQueueTest::test_translate - django.db.utils.OperationalError: out of shared memory
========== 2701 passed, 498 skipped, 8592 errors in 210.54s (0:03:30) ==========
stopping postgresql
waiting for server to shut down....2026-12-21 15:40:08.730 UTC [3788] LOG:  received fast shutdown request
2026-12-21 15:40:08.731 UTC [3788] LOG:  aborting any active transactions
2026-12-21 15:40:08.733 UTC [3788] LOG:  background worker &quot;logical replication launcher&quot; (PID 3797) exited with exit code 1
2026-12-21 15:40:08.921 UTC [3792] LOG:  checkpoint complete: wrote 1454 buffers (8.9%), wrote 4 SLRU buffers; 0 WAL file(s) added, 0 removed, 33 recycled; write=159.640 s, sync=0.180 s, total=159.858 s; sync files=72277, longest=0.001 s, average=0.001 s; distance=533206 kB, estimate=533206 kB; lsn=0/3D0D8BA8, redo lsn=0/2202DCB0
2026-12-21 15:40:08.923 UTC [3792] LOG:  shutting down
2026-12-21 15:40:08.923 UTC [3792] LOG:  checkpoint starting: shutdown immediate
2026-12-21 15:40:09.003 UTC [3792] LOG:  checkpoint complete: wrote 3979 buffers (24.3%), wrote 5 SLRU buffers; 0 WAL file(s) added, 0 removed, 27 recycled; write=0.030 s, sync=0.004 s, total=0.080 s; sync files=1191, longest=0.002 s, average=0.001 s; distance=443051 kB, estimate=524190 kB; lsn=0/3D0D8C20, redo lsn=0/3D0D8C20
2026-12-21 15:40:09.047 UTC [3788] LOG:  database system is shut down
 done
server stopped</pre>
