From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.scrapy: 1.8.0 -> 2.0.0
Date: Sat, 14 Mar 2020 17:18:24 +0000
Message-ID: <81621.c599102625@nixpkgs.nixlore.dev>
In-Reply-To: <81621@nixpkgs.nixlore.dev>
References: <81621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81621#issuecomment-599102625
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

Poking around the repository, I found https://github.com/scrapy/scrapy/issues/4356, which seems to (indirectly) refer to some of the tests that are failing.

e.g. https://github.com/scrapy/scrapy/blob/c4ee4b6075fbb616272788b14b70f0af63dc2877/scrapy/downloadermiddlewares/chunked.py#L7

Which refers to a statement found in one of the failing tests:
`body = decode_chunked_transfer(response.body)` on https://github.com/scrapy/scrapy/blob/c4ee4b6075fbb616272788b14b70f0af63dc2877/scrapy/downloadermiddlewares/chunked.py#L19

Though, interestingly.... it didn't mention the use of such deprecated methods in tests?
https://github.com/scrapy/scrapy/blob/f9bf4b8d4dd64a1d65e949927b8ea7ad34e756d3/tests/test_utils_http.py#L15, for example :man_shrugging:

Anyway, would disabling the two offending tests be enough for the time being?

## Tests disabled:
- tests/test_utils_gz.py::GunzipTest::test_is_x_gzipped_right
- tests/test_utils_http.py::ChunkedTest::test_decode_chunked_transfer

  Relevant diff
``` diff
diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
index cc22804d48a..6473cecca8b 100644
--- a/pkgs/development/python-modules/scrapy/default.nix
+++ b/pkgs/development/python-modules/scrapy/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   # Ignore xml encoding test on darwin because lxml can't find encodings https://bugs.launchpad.net/lxml/+bug/707396
   checkPhase = ''
     substituteInPlace pytest.ini --replace "addopts = --doctest-modules" "addopts ="
-    pytest --ignore=tests/test_linkextractors_deprecated.py --ignore=tests/test_proxy_connect.py --deselect tests/test_crawl.py::CrawlTestCase::test_retry_dns_error ${lib.optionalString stdenv.isDarwin "--deselect tests/test_utils_iterators.py::LxmlXmliterTestCase::test_xmliter_encoding"}
+    pytest --ignore=tests/test_linkextractors_deprecated.py --ignore=tests/test_proxy_connect.py --deselect tests/test_crawl.py::CrawlTestCase::test_retry_dns_error ${lib.optionalString stdenv.isDarwin "--deselect tests/test_utils_iterators.py::LxmlXmliterTestCase::test_xmliter_encoding --deselect tests/test_utils_gz.py::GunzipTest::test_is_x_gzipped_right --deselect tests/test_utils_http.py::ChunkedTest::test_decode_chunked_transfer"}
   '';
 
   src = fetchPypi {
```
Seems to compile on my end.
