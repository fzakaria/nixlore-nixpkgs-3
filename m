From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sqlite-vec: add patch for locale-dependent JSON float parsing recommended by paperless-ngx
Date: Sat, 12 Dec 2026 17:54:15 +0000
Message-ID: <601443.patch.7058628f5acf@nixpkgs.nixlore.dev>
In-Reply-To: <601443@nixpkgs.nixlore.dev>
References: <601443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601443/commits/7058628f5acf5ebcda3fe481f2556460ef484fa0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlite-vec/303.patch   | 177 +++++++++++++++++++++++++
 pkgs/by-name/sq/sqlite-vec/package.nix |   6 +
 2 files changed, 183 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqlite-vec/303.patch

diff --git a/pkgs/by-name/sq/sqlite-vec/303.patch b/pkgs/by-name/sq/sqlite-vec/303.patch
new file mode 100644
index 000000000000..6e486a434655
--- /dev/null
+++ b/pkgs/by-name/sq/sqlite-vec/303.patch
@@ -0,0 +1,177 @@
+From 72e8dc00ef5ec18f776591076c3d46e71d7a5a1a Mon Sep 17 00:00:00 2001
+From: Trenton Holmes <797416+stumpylog@users.noreply.github.com>
+Date: Wed, 10 Jun 2026 16:10:39 -0700
+Subject: [PATCH] Fix locale-dependent JSON float parsing in fvec_from_value
+ (fixes #241)
+
+Replace strtod() with a custom strtod_c() that always uses '.' as the
+decimal separator. strtod(3) respects LC_NUMERIC, so locales like fr_FR
+or de_DE caused JSON vector literals (e.g. '[0.1, 0.2, 0.3]') to be
+rejected with "JSON parsing error".
+---
+ .github/workflows/test.yaml |  2 +
+ sqlite-vec.c                | 76 ++++++++++++++++++++++++++++++++++++-
+ tests/test-locale.py        | 46 ++++++++++++++++++++++
+ 3 files changed, 123 insertions(+), 1 deletion(-)
+ create mode 100644 tests/test-locale.py
+
+diff --git a/.github/workflows/test.yaml b/.github/workflows/test.yaml
+index a71dbbbf..006f29a9 100644
+--- a/.github/workflows/test.yaml
++++ b/.github/workflows/test.yaml
+@@ -11,6 +11,7 @@ jobs:
+     steps:
+       - uses: actions/checkout@v4
+       - uses: astral-sh/setup-uv@v7
++      - run: sudo locale-gen fr_FR.UTF-8
+       - run: ./scripts/vendor.sh
+       - run: make loadable static
+       - run: uv sync --directory tests
+@@ -75,6 +76,7 @@ jobs:
+     steps:
+       - uses: actions/checkout@v4
+       - uses: astral-sh/setup-uv@v7
++      - run: sudo locale-gen fr_FR.UTF-8
+       - run: ./scripts/vendor.sh
+       - run: make loadable static
+       - run: uv sync --directory tests
+diff --git a/sqlite-vec.c b/sqlite-vec.c
+index 7af3b6a7..58f50884 100644
+--- a/sqlite-vec.c
++++ b/sqlite-vec.c
+@@ -69,0 +69,74 @@ typedef size_t usize;
++// Locale-independent strtod for parsing JSON floats.
++// strtod(3) respects LC_NUMERIC, so "1.5" fails in French/German locales
++// where the decimal separator is a comma. This parser always uses '.'.
++static double strtod_c(const char *str, char **endptr) {
++  const char *p = str;
++  double result = 0.0;
++  int sign = 1;
++  int has_digits = 0;
++
++  while (*p == ' ' || *p == '\t' || *p == '\n' || *p == '\r') {
++    p++;
++  }
++
++  if (*p == '-') {
++    sign = -1;
++    p++;
++  } else if (*p == '+') {
++    p++;
++  }
++
++  while (*p >= '0' && *p <= '9') {
++    result = result * 10.0 + (*p - '0');
++    p++;
++    has_digits = 1;
++  }
++
++  if (*p == '.') {
++    double fraction = 0.0;
++    double divisor = 1.0;
++    p++;
++    while (*p >= '0' && *p <= '9') {
++      fraction = fraction * 10.0 + (*p - '0');
++      divisor *= 10.0;
++      p++;
++      has_digits = 1;
++    }
++    result += fraction / divisor;
++  }
++
++  if ((*p == 'e' || *p == 'E') && has_digits) {
++    int exp_sign = 1;
++    int exponent = 0;
++    p++;
++    if (*p == '-') {
++      exp_sign = -1;
++      p++;
++    } else if (*p == '+') {
++      p++;
++    }
++    while (*p >= '0' && *p <= '9') {
++      exponent = exponent * 10 + (*p - '0');
++      p++;
++    }
++    if (exponent > 0) {
++      double exp_mult = pow(10.0, (double)exponent);
++      if (exp_sign == 1) {
++        result *= exp_mult;
++      } else {
++        result /= exp_mult;
++      }
++    }
++  }
++
++  if (endptr) {
++    *endptr = (char *)(has_digits ? p : str);
++  }
++
++  if (result == HUGE_VAL || result == -HUGE_VAL) {
++    errno = ERANGE;
++  }
++
++  return sign * result;
++}
++
+@@ -1043,7 +1117,7 @@ static int fvec_from_value(sqlite3_value *value, f32 **vector,
+       char *endptr;
+ 
+       errno = 0;
+-      double result = strtod(ptr, &endptr);
++      double result = strtod_c(ptr, &endptr);
+       if ((errno != 0 && result == 0) // some interval error?
+           || (errno == ERANGE &&
+               (result == HUGE_VAL || result == -HUGE_VAL)) // too big / smalls
+diff --git a/tests/test-locale.py b/tests/test-locale.py
+new file mode 100644
+index 00000000..ec205417
+--- /dev/null
++++ b/tests/test-locale.py
+@@ -0,0 +1,46 @@
++"""Tests for locale-independent JSON float parsing (issue #241).
++
++strtod(3) respects LC_NUMERIC, so locales like fr_FR or de_DE that use ','
++as the decimal separator would cause vec0 to reject valid JSON vectors like
++'[0.1, 0.2, 0.3]'. The fix replaces strtod with a custom locale-independent
++parser (strtod_c) that always treats '.' as the decimal separator.
++"""
++
++import locale
++import struct
++import pytest
++from helpers import _f32
++
++
++def test_vec0_locale_independent(db):
++    db.execute("create virtual table v using vec0(embedding float[3])")
++
++    original = locale.setlocale(locale.LC_NUMERIC)
++    locale_changed = False
++
++    for candidate in ("fr_FR.UTF-8", "de_DE.UTF-8", "it_IT.UTF-8", "fr_FR", "de_DE"):
++        try:
++            locale.setlocale(locale.LC_NUMERIC, candidate)
++            locale_changed = True
++            break
++        except locale.Error:
++            continue
++
++    try:
++        db.execute("insert into v(rowid, embedding) values (1, '[0.1, 0.2, 0.3]')")
++        db.execute("insert into v(rowid, embedding) values (2, '[1.23, 4.56, 7.89]')")
++        db.execute("insert into v(rowid, embedding) values (3, '[1e-3, 2.5e2, -0.75]')")
++
++        row = db.execute("select embedding from v where rowid = 1").fetchone()
++        assert row[0] == _f32([0.1, 0.2, 0.3])
++
++        row = db.execute("select embedding from v where rowid = 2").fetchone()
++        assert row[0] == _f32([1.23, 4.56, 7.89])
++
++        row = db.execute("select embedding from v where rowid = 3").fetchone()
++        assert row[0] == _f32([1e-3, 2.5e2, -0.75])
++    finally:
++        locale.setlocale(locale.LC_NUMERIC, original)
++
++    if not locale_changed:
++        pytest.skip("No non-C locale available to test locale independence")
diff --git a/pkgs/by-name/sq/sqlite-vec/package.nix b/pkgs/by-name/sq/sqlite-vec/package.nix
index 33191a5f403a..21fcc6af0175 100644
--- a/pkgs/by-name/sq/sqlite-vec/package.nix
+++ b/pkgs/by-name/sq/sqlite-vec/package.nix
@@ -17,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bM0IYcI84PSKBVHKlY+j+dK6bnqO9UPHJixgb/1+Cow=";
   };
 
+  patches = [
+    # Fix locale-dependent JSON float parsing in fvec_from_value
+    # https://github.com/asg017/sqlite-vec/pull/303
+    ./303.patch
+  ];
+
   nativeBuildInputs = [ gettext ];
 
   buildInputs = [ sqlite ];
