From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: support/simplify passing build-time flags
Date: Mon, 30 Nov 2026 03:15:08 +0000
Message-ID: <595342.patch.8fdd6d9d2b8a@nixpkgs.nixlore.dev>
In-Reply-To: <595342@nixpkgs.nixlore.dev>
References: <595342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595342/commits/8fdd6d9d2b8afdd30c8b1bcb35731a519171ea54
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md      | 17 +++++++++++++++++
 doc/redirects.json                              |  3 +++
 .../interpreters/python/cpython/default.nix     |  5 ++++-
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index c65366c1f14a..4da634126479 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -2192,6 +2192,23 @@ in
 mypython
 ```
 
+### How to pass custom build/configure flags to the interpreter? {#python-custom-configure-flags}
+
+Additional flags may be passed to CPython's `configure` script using `extraConfigureFlags`.
+
+These are appended to nixpkgs-set flags. Note that passing `self` will ensure that `mypthon.pkgs` and `mypython.withPackages` correctly use this _modified_ interpreter.
+
+```nix
+let
+  pkgs = import ./. { };
+  mypython = pkgs.python3.override {
+    extraConfigureFlags = [ "--with-builtin-hashlib-hashes=md5,sha1,sha2,sha3,blake2" ];
+    self = mypython;
+  };
+in
+mypython
+```
+
 ### How to add optional dependencies? {#python-optional-dependencies}
 
 Some packages define optional dependencies for additional features. With
diff --git a/doc/redirects.json b/doc/redirects.json
index d08bbf7bac4a..4d9dfe53cd3c 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -4557,6 +4557,9 @@
   "optimizations": [
     "index.html#optimizations"
   ],
+  "python-custom-configure-flags": [
+    "index.html#python-custom-configure-flags"
+  ],
   "python-optional-dependencies": [
     "index.html#python-optional-dependencies"
   ],
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 2fb9abbc269a..3676fff9806d 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -77,6 +77,7 @@
   noldconfigPatch ? ./. + "/${sourceVersion.major}.${sourceVersion.minor}/no-ldconfig.patch",
   enableGIL ? true,
   enableDebug ? false,
+  extraConfigureFlags ? [ ],
 
   # pgo (not reproducible) + -fno-semantic-interposition
   # https://docs.python.org/3/using/configure.html#cmdoption-enable-optimizations
@@ -191,6 +192,7 @@ let
           "null"
         ])
         || n == "packageOverrides"
+        || n == "extraConfigureFlags"
       ) inputs;
       override =
         attr:
@@ -571,7 +573,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isMusl) [
     # dlopen is a no-op in static musl builds, and since we build everything without -fPIC it's better not to pretend.
     "ac_cv_func_dlopen=no"
-  ];
+  ]
+  ++ extraConfigureFlags;
 
   preConfigure = ''
     # Attempt to purify some of the host info collection
