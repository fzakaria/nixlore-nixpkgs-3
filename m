From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfium: 8110 -> 8218
Date: Thu, 17 Dec 2026 03:02:15 +0000
Message-ID: <602631.c7793490852@nixpkgs.nixlore.dev>
In-Reply-To: <602631@nixpkgs.nixlore.dev>
References: <602631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602631#issuecomment-7793490852
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602631 --additional-package pdfium.tests`
Commit: `41ddc8c01fbeadf92e315f98acd818baad8289c4`

---
### `x86_64-linux`

  ❌ 24 packages failed to build:

- kirocrew
- crewai
- aclpubcheck
- cgt-calc
- python314Packages.crewai
- markitdown
- markitdown-mcp
- python314Packages.markitdown
- python314Packages.pdfplumber
- hindsight-api-slim
- scantpaper
- python314Packages.layoutparser
- python314Packages.unstructured-inference
- smbcrawler
- tocpdf
- adscan
- alpaca
- python313Packages.pdfplumber
- python313Packages.crewai
- python313Packages.layoutparser
- python313Packages.unstructured-inference
- python313Packages.markitdown
- convertx
- unstructured-api

  ✅ 5 tests built:

- pdfium.tests.clang
- pdfium.tests.cmake
- pdfium.tests.integration
- pdfium.tests.pypdfium2 (python314Packages.pypdfium2)
- pdfium.tests.cross

  ✅ 45 packages built:

- docuseal
- butterfly
- megacmd
- keeper-commander
- pdfium
- docling
- mealie
- pdfding
- python313Packages.camelot
- python313Packages.fpdf2
- ocrmypdf
- python313Packages.ocrmypdf
- python313Packages.pypdfium2
- docling-serve
- python313Packages.unstructured-client
- python314Packages.camelot
- python313Packages.docling-slim
- python313Packages.docling
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.opensfm
- python314Packages.ocrmypdf
- python314Packages.llama-index-readers-docling
- python314Packages.unstructured-client
- python313Packages.docling-mcp
- python313Packages.paperless-ngx-erechnung
- xsser
- python314Packages.paperless-ngx-erechnung
- python313Packages.llama-index-readers-docling
- stump
- bluebubbles
- python313Packages.opensfm
- pretix
- python313Packages.docling-serve
- python313Packages.docling-jobkit
- tts-mod-vault
- paperless-ngx
- saber
- python314Packages.unstructured
- open-webui
- python313Packages.unstructured

---
### `aarch64-darwin`

  ❌ 20 packages failed to build:

- python313Packages.fpdf2
- python313Packages.ocrmypdf
- python313Packages.pdfplumber
- python314Packages.pdfplumber
- tocpdf
- python313Packages.layoutparser
- python314Packages.layoutparser
- cgt-calc
- kirocrew
- python313Packages.unstructured-inference
- python314Packages.unstructured-inference
- aclpubcheck
- python314Packages.markitdown
- markitdown
- hindsight-api-slim
- python313Packages.markitdown
- markitdown-mcp
- smbcrawler
- mealie
- unstructured-api

  ✅ 3 tests built:

- pdfium.tests.integration
- pdfium.tests.cmake
- pdfium.tests.pypdfium2 (python314Packages.pypdfium2)

  ✅ 30 packages built:

- pdfium
- python313Packages.pypdfium2
- python313Packages.paperless-ngx-erechnung
- python313Packages.unstructured-client
- python314Packages.camelot
- megacmd
- python313Packages.camelot
- python314Packages.fpdf2
- pdfding
- ocrmypdf
- python314Packages.ocrmypdf
- keeper-commander
- python314Packages.paperless-ngx-erechnung
- python314Packages.unstructured-client
- docuseal
- python313Packages.docling-slim
- python313Packages.docling
- python314Packages.docling-slim
- python314Packages.docling-jobkit
- python314Packages.docling
- docling
- python314Packages.docling-mcp
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling
- paperless-ngx
- python314Packages.unstructured
- open-webui
- python313Packages.unstructured

---

Error logs: `x86_64-linux`

python314Packages.pdfplumber
<pre>        &quot;&quot;&quot;

        bpc = pdfium_i.BitmapTypeToNChannels[format]
        if stride is None:
            stride = width * bpc
        else:
            assert stride &gt;= width * bpc

        if buffer is None:
&gt;           buffer = (ctypes.c_ubyte * (stride * height))()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E           OverflowError: cannot fit &#x27;int&#x27; into an index-sized integer

/nix/store/ypkz6v8cxpkzlackdlkfx0spyivx15gw-python3.14-pypdfium2-5.15.2/lib/python3.14/site-packages/pypdfium2/_helpers/bitmap.py:175: OverflowError
----------------------------- Captured stdout call -----------------------------
Failed on: 5914823472250880.pdf
Failed on: 5914823472250880.pdf
=========================== short test summary info ============================
FAILED tests/test_oss_fuzz.py::Test::test_load - OverflowError: cannot fit &#x27;int&#x27; into an index-sized integer
================= 1 failed, 167 passed, 5 deselected in 46.01s =================</pre>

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
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 836 warnings in 274.98s (0:04:34) =</pre>

python313Packages.pdfplumber
<pre>        &quot;&quot;&quot;

        bpc = pdfium_i.BitmapTypeToNChannels[format]
        if stride is None:
            stride = width * bpc
        else:
            assert stride &gt;= width * bpc

        if buffer is None:
&gt;           buffer = (ctypes.c_ubyte * (stride * height))()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E           OverflowError: cannot fit &#x27;int&#x27; into an index-sized integer

/nix/store/xks3m2rgwznj6f4wpr8r0zl9wcqb738m-python3.13-pypdfium2-5.15.2/lib/python3.13/site-packages/pypdfium2/_helpers/bitmap.py:175: OverflowError
----------------------------- Captured stdout call -----------------------------
Failed on: 5914823472250880.pdf
Failed on: 5914823472250880.pdf
=========================== short test summary info ============================
FAILED tests/test_oss_fuzz.py::Test::test_load - OverflowError: cannot fit &#x27;int&#x27; into an index-sized integer
================= 1 failed, 167 passed, 5 deselected in 35.12s =================</pre>

---

Error logs: `aarch64-darwin`

python313Packages.fpdf2
<pre>    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/errors/test_FPDF_errors.py::test_encoding_exception - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_init - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_arabic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_latin_only - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_recommended_fonts_for_script_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_font_recommendation_for_text - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_list_available_unicode_fonts - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_unicode_font_recommendation - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_arabic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_no_script - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_unicode_font_manager_with_real_fonts - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_script_detection_accuracy - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/html/test_html.py::test_bulleted_paragraphs - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
= 15 failed, 2425 passed, 2 skipped, 4 deselected, 1 xfailed, 18 warnings in 78.68s (0:01:18) =</pre>

python313Packages.pdfplumber
<pre>        &quot;&quot;&quot;

        bpc = pdfium_i.BitmapTypeToNChannels[format]
        if stride is None:
            stride = width * bpc
        else:
            assert stride &gt;= width * bpc

        if buffer is None:
&gt;           buffer = (ctypes.c_ubyte * (stride * height))()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E           OverflowError: cannot fit &#x27;int&#x27; into an index-sized integer

/nix/store/51igl8q0zw2p59qwbc1nna80whq5j8jg-python3.13-pypdfium2-5.15.2/lib/python3.13/site-packages/pypdfium2/_helpers/bitmap.py:175: OverflowError
----------------------------- Captured stdout call -----------------------------
Failed on: 5914823472250880.pdf
Failed on: 5914823472250880.pdf
=========================== short test summary info ============================
FAILED tests/test_oss_fuzz.py::Test::test_load - OverflowError: cannot fit &#x27;int&#x27; into an index-sized integer
================= 1 failed, 167 passed, 5 deselected in 13.60s =================</pre>

python314Packages.pdfplumber
<pre>        &quot;&quot;&quot;

        bpc = pdfium_i.BitmapTypeToNChannels[format]
        if stride is None:
            stride = width * bpc
        else:
            assert stride &gt;= width * bpc

        if buffer is None:
&gt;           buffer = (ctypes.c_ubyte * (stride * height))()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E           OverflowError: cannot fit &#x27;int&#x27; into an index-sized integer

/nix/store/dy7483bx45m1445gfvfkfwhgp4ip68pz-python3.14-pypdfium2-5.15.2/lib/python3.14/site-packages/pypdfium2/_helpers/bitmap.py:175: OverflowError
----------------------------- Captured stdout call -----------------------------
Failed on: 5914823472250880.pdf
Failed on: 5914823472250880.pdf
=========================== short test summary info ============================
FAILED tests/test_oss_fuzz.py::Test::test_load - OverflowError: cannot fit &#x27;int&#x27; into an index-sized integer
================= 1 failed, 167 passed, 5 deselected in 21.46s =================</pre>

mealie
<pre>/nix/store/93zqvq2rhmqvls0v90k6h96p29mrjcl6-python3-3.14.10/lib/python3.14/socket.py:961: PermissionError
=========================== short test summary info ============================
SKIPPED [1] tests/integration_tests/user_recipe_tests/test_recipe_bulk_import.py:18: Long Running Scraper
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:263: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:284: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:292: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:313: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:321: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:347: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:374: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:400: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:426: requires ldap service in github actions
SKIPPED [6] tests/unit_tests/test_recipe_parser.py:18: Long Running API Test - manually run when updating the parser
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_async_transport_pins_connection_to_validated_ip - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_async_transport_falls_back_to_a_reachable_address[ips0] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_async_transport_falls_back_to_a_reachable_address[ips1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_sync_post_blocks_loopback_by_default - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_sync_post_allows_configured_host - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/test_main.py::test_dualstack_socket_disables_ipv6_only_when_supported - PermissionError: [Errno 1] Operation not permitted (while attempting to bin...
6 failed, 3969 passed, 16 skipped in 168.50s (0:02:48)</pre>
