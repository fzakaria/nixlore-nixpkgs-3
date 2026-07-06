From: =?utf-8?q?M=C3=A1rton_Boros?= <martonboros@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idrisPackages: remove unmaintained packages
Date: Mon, 06 Jul 2026 05:42:21 +0000
Message-ID: <538876.patch.6c50127a0e6c@nixpkgs.nixlore.dev>
In-Reply-To: <538876@nixpkgs.nixlore.dev>
References: <538876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538876/commits/6c50127a0e6c8a1f310997962a7fde83191571e6
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/array.nix      |  23 ---
 pkgs/development/idris-modules/bi.nix         |  31 ----
 pkgs/development/idris-modules/bifunctors.nix |  22 ---
 pkgs/development/idris-modules/bytes.nix      |  22 ---
 pkgs/development/idris-modules/canvas.nix     |  24 ---
 pkgs/development/idris-modules/categories.nix |  22 ---
 pkgs/development/idris-modules/coda.nix       |  25 ---
 pkgs/development/idris-modules/comonad.nix    |  23 ---
 .../development/idris-modules/composition.nix |  26 ----
 pkgs/development/idris-modules/config.nix     |  34 ----
 pkgs/development/idris-modules/console.nix    |  32 ----
 pkgs/development/idris-modules/containers.nix |  30 ----
 pkgs/development/idris-modules/cube.nix       |  23 ---
 pkgs/development/idris-modules/default.nix    | 145 ------------------
 pkgs/development/idris-modules/derive.nix     |  30 ----
 pkgs/development/idris-modules/dict.nix       |  30 ----
 pkgs/development/idris-modules/dom.nix        |  32 ----
 pkgs/development/idris-modules/electron.nix   |  32 ----
 pkgs/development/idris-modules/eternal.nix    |  33 ----
 pkgs/development/idris-modules/farrp.nix      |  26 ----
 pkgs/development/idris-modules/free.nix       |  25 ---
 pkgs/development/idris-modules/fsm.nix        |  23 ---
 pkgs/development/idris-modules/glfw.nix       |  35 -----
 pkgs/development/idris-modules/graphviz.nix   |  30 ----
 pkgs/development/idris-modules/hamt.nix       |  30 ----
 pkgs/development/idris-modules/hezarfen.nix   |  23 ---
 pkgs/development/idris-modules/hrtime.nix     |  27 ----
 pkgs/development/idris-modules/html.nix       |  36 -----
 pkgs/development/idris-modules/http.nix       |  32 ----
 pkgs/development/idris-modules/http4idris.nix |  26 ----
 pkgs/development/idris-modules/iaia.nix       |  26 ----
 .../idris-modules/idrishighlighter.nix        |  31 ----
 .../development/idris-modules/idrisscript.nix |  23 ---
 pkgs/development/idris-modules/ipkgparser.nix |  31 ----
 .../idris-modules/jheiling-extras.nix         |  26 ----
 .../development/idris-modules/jheiling-js.nix |  31 ----
 pkgs/development/idris-modules/js.nix         |  30 ----
 pkgs/development/idris-modules/lens.nix       |  26 ----
 pkgs/development/idris-modules/lightyear.nix  |  29 ----
 pkgs/development/idris-modules/logic.nix      |  29 ----
 pkgs/development/idris-modules/mapping.nix    |  23 ---
 pkgs/development/idris-modules/mhd.nix        |  34 ----
 pkgs/development/idris-modules/pacman.nix     |  33 ----
 pkgs/development/idris-modules/patricia.nix   |  26 ----
 .../idris-modules/permutations.nix            |  23 ---
 pkgs/development/idris-modules/pfds.nix       |  26 ----
 pkgs/development/idris-modules/pipes.nix      |  23 ---
 pkgs/development/idris-modules/posix.nix      |  25 ---
 pkgs/development/idris-modules/rationals.nix  |  25 ---
 .../idris-modules/recursion_schemes.nix       |  36 -----
 pkgs/development/idris-modules/refined.nix    |  25 ---
 pkgs/development/idris-modules/sdl2.nix       |  42 -----
 pkgs/development/idris-modules/semidirect.nix |  29 ----
 pkgs/development/idris-modules/setoids.nix    |  25 ---
 pkgs/development/idris-modules/smproc.nix     |  26 ----
 pkgs/development/idris-modules/snippets.nix   |  27 ----
 .../idris-modules/software_foundations.nix    |  25 ---
 pkgs/development/idris-modules/tap.nix        |  27 ----
 pkgs/development/idris-modules/test.nix       |  28 ----
 pkgs/development/idris-modules/tlhydra.nix    |  31 ----
 pkgs/development/idris-modules/tomladris.nix  |  33 ----
 pkgs/development/idris-modules/tp.nix         |  26 ----
 pkgs/development/idris-modules/tparsec.nix    |  28 ----
 .../development/idris-modules/transducers.nix |  23 ---
 pkgs/development/idris-modules/trees.nix      |  29 ----
 pkgs/development/idris-modules/union_type.nix |  23 ---
 pkgs/development/idris-modules/vdom.nix       |  25 ---
 pkgs/development/idris-modules/vecspace.nix   |  25 ---
 pkgs/development/idris-modules/webgl.nix      |  26 ----
 pkgs/development/idris-modules/wyvern.nix     |  34 ----
 pkgs/development/idris-modules/xhr.nix        |  26 ----
 pkgs/development/idris-modules/yaml.nix       |  31 ----
 pkgs/development/idris-modules/yampa.nix      |  26 ----
 73 files changed, 2148 deletions(-)
 delete mode 100644 pkgs/development/idris-modules/array.nix
 delete mode 100644 pkgs/development/idris-modules/bi.nix
 delete mode 100644 pkgs/development/idris-modules/bifunctors.nix
 delete mode 100644 pkgs/development/idris-modules/bytes.nix
 delete mode 100644 pkgs/development/idris-modules/canvas.nix
 delete mode 100644 pkgs/development/idris-modules/categories.nix
 delete mode 100644 pkgs/development/idris-modules/coda.nix
 delete mode 100644 pkgs/development/idris-modules/comonad.nix
 delete mode 100644 pkgs/development/idris-modules/composition.nix
 delete mode 100644 pkgs/development/idris-modules/config.nix
 delete mode 100644 pkgs/development/idris-modules/console.nix
 delete mode 100644 pkgs/development/idris-modules/containers.nix
 delete mode 100644 pkgs/development/idris-modules/cube.nix
 delete mode 100644 pkgs/development/idris-modules/derive.nix
 delete mode 100644 pkgs/development/idris-modules/dict.nix
 delete mode 100644 pkgs/development/idris-modules/dom.nix
 delete mode 100644 pkgs/development/idris-modules/electron.nix
 delete mode 100644 pkgs/development/idris-modules/eternal.nix
 delete mode 100644 pkgs/development/idris-modules/farrp.nix
 delete mode 100644 pkgs/development/idris-modules/free.nix
 delete mode 100644 pkgs/development/idris-modules/fsm.nix
 delete mode 100644 pkgs/development/idris-modules/glfw.nix
 delete mode 100644 pkgs/development/idris-modules/graphviz.nix
 delete mode 100644 pkgs/development/idris-modules/hamt.nix
 delete mode 100644 pkgs/development/idris-modules/hezarfen.nix
 delete mode 100644 pkgs/development/idris-modules/hrtime.nix
 delete mode 100644 pkgs/development/idris-modules/html.nix
 delete mode 100644 pkgs/development/idris-modules/http.nix
 delete mode 100644 pkgs/development/idris-modules/http4idris.nix
 delete mode 100644 pkgs/development/idris-modules/iaia.nix
 delete mode 100644 pkgs/development/idris-modules/idrishighlighter.nix
 delete mode 100644 pkgs/development/idris-modules/idrisscript.nix
 delete mode 100644 pkgs/development/idris-modules/ipkgparser.nix
 delete mode 100644 pkgs/development/idris-modules/jheiling-extras.nix
 delete mode 100644 pkgs/development/idris-modules/jheiling-js.nix
 delete mode 100644 pkgs/development/idris-modules/js.nix
 delete mode 100644 pkgs/development/idris-modules/lens.nix
 delete mode 100644 pkgs/development/idris-modules/lightyear.nix
 delete mode 100644 pkgs/development/idris-modules/logic.nix
 delete mode 100644 pkgs/development/idris-modules/mapping.nix
 delete mode 100644 pkgs/development/idris-modules/mhd.nix
 delete mode 100644 pkgs/development/idris-modules/pacman.nix
 delete mode 100644 pkgs/development/idris-modules/patricia.nix
 delete mode 100644 pkgs/development/idris-modules/permutations.nix
 delete mode 100644 pkgs/development/idris-modules/pfds.nix
 delete mode 100644 pkgs/development/idris-modules/pipes.nix
 delete mode 100644 pkgs/development/idris-modules/posix.nix
 delete mode 100644 pkgs/development/idris-modules/rationals.nix
 delete mode 100644 pkgs/development/idris-modules/recursion_schemes.nix
 delete mode 100644 pkgs/development/idris-modules/refined.nix
 delete mode 100644 pkgs/development/idris-modules/sdl2.nix
 delete mode 100644 pkgs/development/idris-modules/semidirect.nix
 delete mode 100644 pkgs/development/idris-modules/setoids.nix
 delete mode 100644 pkgs/development/idris-modules/smproc.nix
 delete mode 100644 pkgs/development/idris-modules/snippets.nix
 delete mode 100644 pkgs/development/idris-modules/software_foundations.nix
 delete mode 100644 pkgs/development/idris-modules/tap.nix
 delete mode 100644 pkgs/development/idris-modules/test.nix
 delete mode 100644 pkgs/development/idris-modules/tlhydra.nix
 delete mode 100644 pkgs/development/idris-modules/tomladris.nix
 delete mode 100644 pkgs/development/idris-modules/tp.nix
 delete mode 100644 pkgs/development/idris-modules/tparsec.nix
 delete mode 100644 pkgs/development/idris-modules/transducers.nix
 delete mode 100644 pkgs/development/idris-modules/trees.nix
 delete mode 100644 pkgs/development/idris-modules/union_type.nix
 delete mode 100644 pkgs/development/idris-modules/vdom.nix
 delete mode 100644 pkgs/development/idris-modules/vecspace.nix
 delete mode 100644 pkgs/development/idris-modules/webgl.nix
 delete mode 100644 pkgs/development/idris-modules/wyvern.nix
 delete mode 100644 pkgs/development/idris-modules/xhr.nix
 delete mode 100644 pkgs/development/idris-modules/yaml.nix
 delete mode 100644 pkgs/development/idris-modules/yampa.nix

diff --git a/pkgs/development/idris-modules/array.nix b/pkgs/development/idris-modules/array.nix
deleted file mode 100644
index d31482cf68ed..000000000000
--- a/pkgs/development/idris-modules/array.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "array";
-  version = "2016-10-14";
-
-  src = fetchFromGitHub {
-    owner = "idris-hackers";
-    repo = "idris-array";
-    rev = "eb5c034d3c65b5cf465bd0715e65859b8f69bf15";
-    hash = "sha256-ULrrmCRTEMASLgCg9D/ALRQf9JJey09A7HYTY5q3DZE=";
-  };
-
-  meta = {
-    description = "Primitive flat arrays containing Idris values";
-    homepage = "https://github.com/idris-hackers/idris-array";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/bi.nix b/pkgs/development/idris-modules/bi.nix
deleted file mode 100644
index 9d8dfeee623e..000000000000
--- a/pkgs/development/idris-modules/bi.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  pruviloj,
-  lib,
-}:
-build-idris-package {
-  pname = "bi";
-  version = "2018-06-25";
-
-  ipkgName = "Bi";
-  idrisDeps = [
-    contrib
-    pruviloj
-  ];
-
-  src = fetchFromGitHub {
-    owner = "sbp";
-    repo = "idris-bi";
-    rev = "6bd90fb30b06ab02438efb5059e2fc699fdc7787";
-    hash = "sha256-I5tGkK8rlnXDnyX5Poi6cUt8eJaVmBxqmIi+eDUopd8=";
-  };
-
-  meta = {
-    description = "Idris Binary Integer Arithmetic, porting PArith, NArith, and ZArith from Coq";
-    homepage = "https://github.com/sbp/idris-bi";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/bifunctors.nix b/pkgs/development/idris-modules/bifunctors.nix
deleted file mode 100644
index e7bdd7244263..000000000000
--- a/pkgs/development/idris-modules/bifunctors.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "bifunctors";
-  version = "2017-02-07";
-
-  src = fetchFromGitHub {
-    owner = "japesinator";
-    repo = "Idris-Bifunctors";
-    rev = "be7b8bde88331ad3af87e5c0a23fc0f3d52f3868";
-    hash = "sha256-2BsVc2lYC+ebTTTq8rYXlpCFw4EVrJt3eOCJCikq1zE=";
-  };
-
-  meta = {
-    description = "Small bifunctor library for idris";
-    homepage = "https://github.com/japesinator/Idris-Bifunctors";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/bytes.nix b/pkgs/development/idris-modules/bytes.nix
deleted file mode 100644
index 5f87e8d34eb1..000000000000
--- a/pkgs/development/idris-modules/bytes.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "bytes";
-  version = "2018-02-10";
-
-  src = fetchFromGitHub {
-    owner = "ziman";
-    repo = "idris-bytes";
-    rev = "c0ed9db526d4529780f9d7d2636a40faa07661a5";
-    hash = "sha256-1zX0MzvfsZhySn93SqTxbmm1Od5PZFmcrLHMXME8y/c=";
-  };
-
-  meta = {
-    description = "FFI-based byte buffers for Idris";
-    homepage = "https://github.com/ziman/idris-bytes";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/canvas.nix b/pkgs/development/idris-modules/canvas.nix
deleted file mode 100644
index efd2e5781268..000000000000
--- a/pkgs/development/idris-modules/canvas.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "canvas";
-  version = "2017-11-09";
-
-  ipkgName = "idriscanvas";
-
-  src = fetchFromGitHub {
-    owner = "JinWuZhao";
-    repo = "idriscanvas";
-    rev = "2957c78c0721ec3afaee9d64e051a8f8d9b6f426";
-    hash = "sha256-3itwFg8Yxoq8Cc82XHMAqixAIKvObFEvvEGOHRmeOUo=";
-  };
-
-  meta = {
-    description = "Idris FFI binding for html5 canvas 2d api";
-    homepage = "https://github.com/JinWuZhao/idriscanvas";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/categories.nix b/pkgs/development/idris-modules/categories.nix
deleted file mode 100644
index c7823824fb07..000000000000
--- a/pkgs/development/idris-modules/categories.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "categories";
-  version = "2018-07-02";
-
-  src = fetchFromGitHub {
-    owner = "danilkolikov";
-    repo = "categories";
-    rev = "a1e0ac0f0da2e336a7d3900051892ff7ed504c35";
-    hash = "sha256-wjmuGkIzrmPbrJnmzoKuhqfBBja8NdUm46UVFz+qda0=";
-  };
-
-  meta = {
-    description = "Category Theory";
-    homepage = "https://github.com/danilkolikov/categories";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/coda.nix b/pkgs/development/idris-modules/coda.nix
deleted file mode 100644
index 43bffa900bf1..000000000000
--- a/pkgs/development/idris-modules/coda.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "coda";
-  version = "2018-01-25";
-
-  ipkgName = "Coda";
-
-  src = fetchFromGitHub {
-    owner = "ostera";
-    repo = "idris-coda";
-    rev = "0d8b29b7b73aa1ea80bf216e5e6dea5e81156e32";
-    hash = "sha256-z/W2NBEJjCWlNjC5GHBja8r5gikdEDPkBvCS6+/Qlx8=";
-  };
-
-  meta = {
-    description = "Some Idris libraries including nodejs bindings and ISO8601 Date and Time";
-    homepage = "https://github.com/ostera/idris-coda";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/comonad.nix b/pkgs/development/idris-modules/comonad.nix
deleted file mode 100644
index 9dc1f219db39..000000000000
--- a/pkgs/development/idris-modules/comonad.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "comonad";
-  version = "2018-02-26";
-
-  src = fetchFromGitHub {
-    owner = "vmchale";
-    repo = "comonad";
-    rev = "23282592d4506708bdff79bfe1770c5f7a4ccb92";
-    hash = "sha256-TA0wNQ2SprMBYrlXT+M9CA04DEuD/JiKTpkT+Uy3M0Y=";
-  };
-
-  meta = {
-    description = "Comonads for Idris";
-    homepage = "https://github.com/vmchale/comonad";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/composition.nix b/pkgs/development/idris-modules/composition.nix
deleted file mode 100644
index 40d202be5558..000000000000
--- a/pkgs/development/idris-modules/composition.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  hezarfen,
-  lib,
-}:
-build-idris-package {
-  pname = "composition";
-  version = "2017-11-12";
-
-  idrisDeps = [ hezarfen ];
-
-  src = fetchFromGitHub {
-    owner = "vmchale";
-    repo = "composition";
-    rev = "8f05e8db750793a9992b315dc0a2c327b837ec8b";
-    hash = "sha256-yKs5d8Yqi1DCMpJdjbDa2JKRbQkrbpXBi8OZ3n8nghQ=";
-  };
-
-  meta = {
-    description = "Composition extras for Idris";
-    homepage = "https://github.com/vmchale/composition";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/config.nix b/pkgs/development/idris-modules/config.nix
deleted file mode 100644
index 087726f56e75..000000000000
--- a/pkgs/development/idris-modules/config.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  effects,
-  containers,
-  lightyear,
-  test,
-  lib,
-}:
-build-idris-package {
-  pname = "config";
-  version = "2017-11-06";
-
-  idrisDeps = [
-    effects
-    containers
-    lightyear
-    test
-  ];
-
-  src = fetchFromGitHub {
-    owner = "benclifford";
-    repo = "idris-config";
-    rev = "92f98652f5cb06a76c47809f16c661ec6cf11048";
-    hash = "sha256-iZkVOdHFCsSvPlqImzrta1paqLGcDvhbRW7u3AgVXPA=";
-  };
-
-  meta = {
-    description = "Parsers for various configuration files written in Idris";
-    homepage = "https://github.com/benclifford/idris-config";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/console.nix b/pkgs/development/idris-modules/console.nix
deleted file mode 100644
index ff466635641c..000000000000
--- a/pkgs/development/idris-modules/console.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  idrisscript,
-  hrtime,
-  webgl,
-  lib,
-}:
-build-idris-package {
-  pname = "console";
-  version = "2017-04-20";
-
-  idrisDeps = [
-    idrisscript
-    hrtime
-    webgl
-  ];
-
-  src = fetchFromGitHub {
-    owner = "pierrebeaucamp";
-    repo = "idris-console";
-    rev = "14b6bd6bf6bd78dd3935e3de12e16f8ee41e29e4";
-    hash = "sha256-ywPe5/+9xTSAh8KmQ1Ajyiu/dbVwuXWTEebp4Sx3xDI=";
-  };
-
-  meta = {
-    description = "Idris library to interact with the browser console";
-    homepage = "https://github.com/pierrebeaucamp/idris-console";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/containers.nix b/pkgs/development/idris-modules/containers.nix
deleted file mode 100644
index 687e97b9a6b9..000000000000
--- a/pkgs/development/idris-modules/containers.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  effects,
-  test,
-  lib,
-}:
-build-idris-package {
-  pname = "containers";
-  version = "2017-09-10";
-
-  idrisDeps = [
-    effects
-    test
-  ];
-
-  src = fetchFromGitHub {
-    owner = "jfdm";
-    repo = "idris-containers";
-    rev = "fb96aaa3f40faa432cd7a36d956dbc4fe9279234";
-    hash = "sha256-TZQZUP5WYy1NsrCDwMA5qh7FEePYwr//YhgtnVpT0m8=";
-  };
-
-  meta = {
-    description = "Various data structures for use in the Idris Language";
-    homepage = "https://github.com/jfdm/idris-containers";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/cube.nix b/pkgs/development/idris-modules/cube.nix
deleted file mode 100644
index 15c089aa0e2f..000000000000
--- a/pkgs/development/idris-modules/cube.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "cube";
-  version = "2017-07-05";
-
-  src = fetchFromGitHub {
-    owner = "aatxe";
-    repo = "cube.idr";
-    rev = "edf66d82b3a363dc65c6f5416c9e24e746bad71e";
-    hash = "sha256-r3+obb+Bi7aM2dM60o7TulpTpLd+Sw6/kUthsoAsZIY=";
-  };
-
-  meta = {
-    description = "Implementation of the Lambda Cube in Idris";
-    homepage = "https://github.com/aatxe/cube.idr";
-    license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/default.nix b/pkgs/development/idris-modules/default.nix
index a751fc0462b2..c5989d49a306 100644
--- a/pkgs/development/idris-modules/default.nix
+++ b/pkgs/development/idris-modules/default.nix
@@ -69,158 +69,13 @@ let
 
       # Libraries
 
-      array = callPackage ./array.nix { };
-
-      bi = callPackage ./bi.nix { };
-
-      bifunctors = callPackage ./bifunctors.nix { };
-
-      bytes = callPackage ./bytes.nix { };
-
-      canvas = callPackage ./canvas.nix { };
-
-      categories = callPackage ./categories.nix { };
-
-      coda = callPackage ./coda.nix { };
-
-      config = callPackage ./config.nix { };
-
-      comonad = callPackage ./comonad.nix { };
-
-      composition = callPackage ./composition.nix { };
-
-      console = callPackage ./console.nix { };
-
-      containers = callPackage ./containers.nix { };
-
-      cube = callPackage ./cube.nix { };
-
-      derive = callPackage ./derive.nix { };
-
-      dict = callPackage ./dict.nix { };
-
-      dom = callPackage ./dom.nix { };
-
-      electron = callPackage ./electron.nix { };
-
-      eternal = callPackage ./eternal.nix { };
-
-      farrp = callPackage ./farrp.nix { };
-
-      free = callPackage ./free.nix { };
-
-      fsm = callPackage ./fsm.nix { };
-
-      glfw = callPackage ./glfw.nix { };
-
-      graphviz = callPackage ./graphviz.nix { };
-
-      hamt = callPackage ./hamt.nix { };
-
-      html = callPackage ./html.nix { };
-
-      hezarfen = callPackage ./hezarfen.nix { };
-
-      hrtime = callPackage ./hrtime.nix { };
-
-      http = callPackage ./http.nix { };
-
-      http4idris = callPackage ./http4idris.nix { };
-
-      iaia = callPackage ./iaia.nix { };
-
-      idrishighlighter = callPackage ./idrishighlighter.nix { };
-
-      idrisscript = callPackage ./idrisscript.nix { };
-
-      ipkgparser = callPackage ./ipkgparser.nix { };
-
-      jheiling-extras = callPackage ./jheiling-extras.nix { };
-
-      jheiling-js = callPackage ./jheiling-js.nix { };
-
-      js = callPackage ./js.nix { };
-
-      lens = callPackage ./lens.nix { };
-
-      lightyear = callPackage ./lightyear.nix { };
-
-      logic = callPackage ./logic.nix { };
-
-      mapping = callPackage ./mapping.nix { };
-
-      mhd = callPackage ./mhd.nix { };
-
-      pacman = callPackage ./pacman.nix { };
-
-      patricia = callPackage ./patricia.nix { };
-
-      permutations = callPackage ./permutations.nix { };
-
-      pfds = callPackage ./pfds.nix { };
-
-      pipes = callPackage ./pipes.nix { };
-
-      posix = callPackage ./posix.nix { };
-
       quantities = callPackage ./quantities.nix { };
 
-      rationals = callPackage ./rationals.nix { };
-
-      recursion_schemes = callPackage ./recursion_schemes.nix { };
-
-      refined = callPackage ./refined.nix { };
-
-      sdl2 = callPackage ./sdl2.nix { };
-
-      semidirect = callPackage ./semidirect.nix { };
-
-      setoids = callPackage ./setoids.nix { };
-
-      smproc = callPackage ./smproc.nix { };
-
-      snippets = callPackage ./snippets.nix { };
-
-      software_foundations = callPackage ./software_foundations.nix { };
-
       specdris = callPackage ./specdris.nix { };
 
-      tap = callPackage ./tap.nix { };
-
-      test = callPackage ./test.nix { };
-
       tf-random = callPackage ./tfrandom.nix { };
 
-      tlhydra = callPackage ./tlhydra.nix { };
-
-      tomladris = callPackage ./tomladris.nix { };
-
-      tp = callPackage ./tp.nix { };
-
-      tparsec = callPackage ./tparsec.nix { };
-
-      transducers = callPackage ./transducers.nix { };
-
-      trees = callPackage ./trees.nix { };
-
-      union_type = callPackage ./union_type.nix { };
-
-      vdom = callPackage ./vdom.nix { };
-
-      vecspace = callPackage ./vecspace.nix { };
-
-      webgl = callPackage ./webgl.nix { };
-
       wl-pprint = callPackage ./wl-pprint.nix { };
-
-      wyvern = callPackage ./wyvern.nix { };
-
-      xhr = callPackage ./xhr.nix { };
-
-      yaml = callPackage ./yaml.nix { };
-
-      yampa = callPackage ./yampa.nix { };
-
     }
     // builtins_
     // pkgs.lib.optionalAttrs config.allowAliases {
diff --git a/pkgs/development/idris-modules/derive.nix b/pkgs/development/idris-modules/derive.nix
deleted file mode 100644
index b578b988bcea..000000000000
--- a/pkgs/development/idris-modules/derive.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  pruviloj,
-  lib,
-}:
-build-idris-package {
-  pname = "derive";
-  version = "2018-07-02";
-
-  idrisDeps = [
-    contrib
-    pruviloj
-  ];
-
-  src = fetchFromGitHub {
-    owner = "david-christiansen";
-    repo = "derive-all-the-instances";
-    rev = "0a9a5082d4ab6f879a2c141d1a7b645fa73fd950";
-    hash = "sha256-lTzhHwg37J38M2dLB9boPBKfMxPhFEq/jDXtGWoJ6hs=";
-  };
-
-  meta = {
-    description = "Type class deriving with elaboration reflection";
-    homepage = "https://github.com/davlum/derive-all-the-instances";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/dict.nix b/pkgs/development/idris-modules/dict.nix
deleted file mode 100644
index c5ed3f8fc5af..000000000000
--- a/pkgs/development/idris-modules/dict.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "dict";
-  version = "2016-12-26";
-
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "be5invis";
-    repo = "idris-dict";
-    rev = "dddc7c9f45e079b151ee03c9752b968ceeab9dab";
-    hash = "sha256-MaL+Fk5Vh+10hKV+ghJUJiEiQ+EgcJE8QehdtQHBMaM=";
-  };
-
-  postUnpack = ''
-    sed -i 's/\"//g' source/dict.ipkg
-  '';
-
-  meta = {
-    description = "Dict k v in Idris";
-    homepage = "https://github.com/be5invis/idris-dict";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/dom.nix b/pkgs/development/idris-modules/dom.nix
deleted file mode 100644
index 63b8df5fa6cd..000000000000
--- a/pkgs/development/idris-modules/dom.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  idrisscript,
-  html,
-  xhr,
-  lib,
-}:
-build-idris-package {
-  pname = "dom";
-  version = "2017-04-22";
-
-  idrisDeps = [
-    idrisscript
-    html
-    xhr
-  ];
-
-  src = fetchFromGitHub {
-    owner = "pierrebeaucamp";
-    repo = "idris-dom";
-    rev = "6e5a2d143f62ef422358924ee7db6e8147cdc531";
-    hash = "sha256-nfTGYaW3PmAJs8SvjyJWT46yXjRtHmBnlDk1waev6Zs=";
-  };
-
-  meta = {
-    description = "Idris library to interact with the DOM";
-    homepage = "https://github.com/pierrebeaucamp/idris-dom";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/electron.nix b/pkgs/development/idris-modules/electron.nix
deleted file mode 100644
index 74ae1522dcac..000000000000
--- a/pkgs/development/idris-modules/electron.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  jheiling-extras,
-  jheiling-js,
-  lib,
-}:
-build-idris-package {
-  pname = "electron";
-  version = "2016-03-07";
-
-  idrisDeps = [
-    contrib
-    jheiling-extras
-    jheiling-js
-  ];
-
-  src = fetchFromGitHub {
-    owner = "jheiling";
-    repo = "idris-electron";
-    rev = "f0e86f52b8e5a546a2bf714709b659c1c0b04395";
-    hash = "sha256-lsf1CjwQ28iqUgXb4+6rVhQrmiRlLgygAfRft6U/6uY=";
-  };
-
-  meta = {
-    description = "Electron bindings for Idris";
-    homepage = "https://github.com/jheiling/idris-electron";
-    license = lib.licenses.unlicense;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/eternal.nix b/pkgs/development/idris-modules/eternal.nix
deleted file mode 100644
index 2912228b1690..000000000000
--- a/pkgs/development/idris-modules/eternal.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  effects,
-  lib,
-}:
-build-idris-package {
-  pname = "eternal";
-  version = "2018-07-02";
-
-  idrisDeps = [ effects ];
-
-  src = fetchFromGitHub {
-    owner = "Heather";
-    repo = "Control.Eternal.Idris";
-    rev = "2f84b0dd49a7a29a2f852ba96cabfe8322e0852b";
-    hash = "sha256-evfJI5uHLE1cL7CSvqNfQspDqv3RAkr5cAVEHJ/lDPU=";
-  };
-
-  postUnpack = ''
-    printf 'makefile = Makefile\n' >> source/eternal.ipkg
-    printf 'objs = readProcess.o\n' >> source/eternal.ipkg
-    sed -i 's/\/usr\/local\/idris\/readProcess.h/readProcess.h/g' source/Control/Eternal/System/Process.idr
-    sed -i 's/\/usr\/local\/idris\/readProcess.o/readProcess.o/g' source/Control/Eternal/System/Process.idr
-  '';
-
-  meta = {
-    description = "Infix pipe operators and some Nat, Float, String conversions";
-    homepage = "https://github.com/Heather/Control.Eternal.Idris";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/farrp.nix b/pkgs/development/idris-modules/farrp.nix
deleted file mode 100644
index ef45d2f25f0e..000000000000
--- a/pkgs/development/idris-modules/farrp.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  effects,
-  lib,
-}:
-build-idris-package {
-  pname = "farrp";
-  version = "2018-02-13";
-
-  idrisDeps = [ effects ];
-
-  src = fetchFromGitHub {
-    owner = "lambda-11235";
-    repo = "FarRP";
-    rev = "d592957232968743f8862e49d5a8d52e13340444";
-    hash = "sha256-AB64z1Xy7vQ3xiRG3hQIb8KD1I2kszfn+Sz000A5Lv8=";
-  };
-
-  meta = {
-    description = "Arrowized FRP library for Idris with static safety guarantees";
-    homepage = "https://github.com/lambda-11235/FarRP";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/free.nix b/pkgs/development/idris-modules/free.nix
deleted file mode 100644
index 08fd76aaca97..000000000000
--- a/pkgs/development/idris-modules/free.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "free";
-  version = "2017-07-03";
-
-  ipkgName = "idris-free";
-
-  src = fetchFromGitHub {
-    owner = "idris-hackers";
-    repo = "idris-free";
-    rev = "919950fb6a9d97c139c2d102402fec094a99c397";
-    hash = "sha256-R5e+2qg8CfmCE+AXeJbMzATz0vVhVGLVOG1KpoJTjdg=";
-  };
-
-  meta = {
-    description = "Free Monads and useful constructions to work with them";
-    homepage = "https://github.com/idris-hackers/idris-free";
-    license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/fsm.nix b/pkgs/development/idris-modules/fsm.nix
deleted file mode 100644
index 8764e101de9c..000000000000
--- a/pkgs/development/idris-modules/fsm.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "fsm";
-  version = "2017-04-16";
-
-  src = fetchFromGitHub {
-    owner = "ctford";
-    repo = "flying-spaghetti-monster";
-    rev = "9253db1048d155b9d72dd5319f0a2072b574d406";
-    hash = "sha256-NDyaTx6qUm8uriGidYcFmpBAcjyEofZBlG1Q7fvFM1g=";
-  };
-
-  meta = {
-    description = "Comonads for Idris";
-    homepage = "https://github.com/ctford/flying-spaghetti-monster";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/glfw.nix b/pkgs/development/idris-modules/glfw.nix
deleted file mode 100644
index 3172884dbcee..000000000000
--- a/pkgs/development/idris-modules/glfw.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  effects,
-  lib,
-  pkgs,
-}:
-build-idris-package {
-  pname = "glfw";
-  version = "2016-12-05";
-
-  idrisDeps = [ effects ];
-
-  nativeBuildInputs = [ pkgs.pkg-config ];
-  extraBuildInputs = [ pkgs.glfw ];
-
-  postPatch = ''
-    substituteInPlace src/MakefileGlfw \
-      --replace glfw3 "glfw3 gl"
-  '';
-
-  src = fetchFromGitHub {
-    owner = "eckart";
-    repo = "glfw-idris";
-    rev = "10220a734b69f3b884683041a1a9c533800b663a";
-    hash = "sha256-DWNvf/FEcUX48cGxab88Hvkda1e0Y/i9JrU8Y6SivhA=";
-  };
-
-  meta = {
-    description = "GLFW bindings for Idris";
-    homepage = "https://github.com/eckart/glfw-idris";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/graphviz.nix b/pkgs/development/idris-modules/graphviz.nix
deleted file mode 100644
index 7ff083e8d173..000000000000
--- a/pkgs/development/idris-modules/graphviz.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitLab,
-  lightyear,
-  lib,
-}:
-build-idris-package {
-  pname = "graphviz";
-  version = "2017-01-16";
-
-  idrisDeps = [ lightyear ];
-
-  src = fetchFromGitLab {
-    owner = "mgttlinger";
-    repo = "idris-graphviz";
-    rev = "805da92ac888530134c3b4090fae0d025d86bb05";
-    hash = "sha256-XVIYtch//KU9OuiyZpaK8OuorHy3/8IcdU0ZzKl8f4o=";
-  };
-
-  postUnpack = ''
-    sed -i "/^author /cauthor = Merlin Goettlinger" source/graphviz.ipkg
-  '';
-
-  meta = {
-    description = "Parser and library for graphviz dot files";
-    homepage = "https://gitlab.com/mgttlinger/idris-graphviz";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/hamt.nix b/pkgs/development/idris-modules/hamt.nix
deleted file mode 100644
index e08e4d620c4a..000000000000
--- a/pkgs/development/idris-modules/hamt.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  effects,
-  lib,
-}:
-build-idris-package {
-  pname = "hamt";
-  version = "2016-11-15";
-
-  idrisDeps = [
-    contrib
-    effects
-  ];
-
-  src = fetchFromGitHub {
-    owner = "bamboo";
-    repo = "idris-hamt";
-    rev = "e70f3eedddb5ccafea8e386762b8421ba63c495a";
-    hash = "sha256-sQamYi9rIEYol9GfYZbhqmUAt6HIsG+HrW72BkSWXlQ=";
-  };
-
-  meta = {
-    description = "Idris Hash Array Mapped Trie";
-    homepage = "https://github.com/bamboo/idris-hamt";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/hezarfen.nix b/pkgs/development/idris-modules/hezarfen.nix
deleted file mode 100644
index 8b5831b19aef..000000000000
--- a/pkgs/development/idris-modules/hezarfen.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "hezarfen";
-  version = "2018-02-03";
-
-  src = fetchFromGitHub {
-    owner = "joom";
-    repo = "hezarfen";
-    rev = "079884d85619cd187ae67230480a1f37327f8d78";
-    hash = "sha256-t4d1RDwc7o/STKZtmGT8J0fW0pdydUBHJabfrR4ogXw=";
-  };
-
-  meta = {
-    description = "Theorem prover for intuitionistic propositional logic in Idris, with metaprogramming features";
-    homepage = "https://github.com/joom/hezarfen";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/hrtime.nix b/pkgs/development/idris-modules/hrtime.nix
deleted file mode 100644
index 07e029079640..000000000000
--- a/pkgs/development/idris-modules/hrtime.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  idrisscript,
-  lib,
-}:
-build-idris-package {
-  pname = "hrtime";
-  version = "2017-04-16";
-
-  ipkgName = "hrTime";
-  idrisDeps = [ idrisscript ];
-
-  src = fetchFromGitHub {
-    owner = "pierrebeaucamp";
-    repo = "idris-hrtime";
-    rev = "e1f54ce74bde871010ae76d9afd42048cd2aae83";
-    hash = "sha256-gKIKTHeov/X2CZ5DLCKVN2GavJ19dVZZdAeGO0O8tWY=";
-  };
-
-  meta = {
-    description = "Idris library for high resolution time";
-    homepage = "https://github.com/pierrebeaucamp/idris-hrtime";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/html.nix b/pkgs/development/idris-modules/html.nix
deleted file mode 100644
index ffbc45e9fc69..000000000000
--- a/pkgs/development/idris-modules/html.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  idrisscript,
-  hrtime,
-  webgl,
-  lib,
-}:
-build-idris-package {
-  pname = "html";
-  version = "2017-04-23";
-
-  idrisDeps = [
-    idrisscript
-    hrtime
-    webgl
-  ];
-
-  src = fetchFromGitHub {
-    owner = "pierrebeaucamp";
-    repo = "idris-html";
-    rev = "f59ecc560d7008ba26dda83f11319bb24ed6c508";
-    hash = "sha256-EUAreSB2tQgvTH0N3fiMzVp8iD7LzapNHn406uemTGQ=";
-  };
-
-  postUnpack = ''
-    sed -i "s/hrTime/hrtime/g" source/html.ipkg
-  '';
-
-  meta = {
-    description = "Idris library to interact with HTML";
-    homepage = "https://github.com/pierrebeaucamp/idris-html";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/http.nix b/pkgs/development/idris-modules/http.nix
deleted file mode 100644
index 7d6ad1bd4981..000000000000
--- a/pkgs/development/idris-modules/http.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lightyear,
-  bytes,
-  lib,
-}:
-build-idris-package {
-  pname = "http";
-  version = "2018-02-25";
-
-  idrisDeps = [
-    contrib
-    lightyear
-    bytes
-  ];
-
-  src = fetchFromGitHub {
-    owner = "uwap";
-    repo = "idris-http";
-    rev = "dc4a31543f87c0bc44cbaa98192f0303cd8dd82e";
-    hash = "sha256-iF5PStEznJz+Cj/8kpC1F27mp+blAXUeca76GUvkeak=";
-  };
-
-  meta = {
-    description = "HTTP library for idris";
-    homepage = "https://github.com/uwap/idris-http";
-    license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/http4idris.nix b/pkgs/development/idris-modules/http4idris.nix
deleted file mode 100644
index 455b9cf7b733..000000000000
--- a/pkgs/development/idris-modules/http4idris.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "http4idris";
-  version = "2018-01-16";
-
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "A1kmm";
-    repo = "http4idris";
-    rev = "f44ffd2a15628869c7aadf241e3c9b1ee7b40941";
-    hash = "sha256-PHD4N0Yl0N9ZlvV1VA9IFBkJEY54fpOqPPVgvXo+epk=";
-  };
-
-  meta = {
-    description = "Experimental HTTP framework for Idris";
-    homepage = "https://github.com/A1kmm/http4idris";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/iaia.nix b/pkgs/development/idris-modules/iaia.nix
deleted file mode 100644
index c9fd5fbb66fb..000000000000
--- a/pkgs/development/idris-modules/iaia.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "iaia";
-  version = "2017-11-10";
-
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "sellout";
-    repo = "Iaia";
-    rev = "dce68d2b63a26dad7c94459773eae2d42686fa05";
-    hash = "sha256-qRhKqurkCDrURuer54NA/yTIbkEKMZ5lNFyPjjZ0CQg=";
-  };
-
-  meta = {
-    description = "Recursion scheme library for Idris";
-    homepage = "https://github.com/sellout/Iaia";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/idrishighlighter.nix b/pkgs/development/idris-modules/idrishighlighter.nix
deleted file mode 100644
index 314641f96312..000000000000
--- a/pkgs/development/idris-modules/idrishighlighter.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  effects,
-  lightyear,
-  lib,
-}:
-build-idris-package {
-  pname = "idrishighlighter";
-  version = "2018-02-22";
-
-  ipkgName = "idris-code-highlighter";
-  idrisDeps = [
-    effects
-    lightyear
-  ];
-
-  src = fetchFromGitHub {
-    owner = "david-christiansen";
-    repo = "idris-code-highlighter";
-    rev = "708a29c7d1433adf7b0f69d1aec50e69b2915bba";
-    hash = "sha256-hT+p2Sg1Zhb0CL4Jk4S0b36bftEkYSlJ/PzAL4X7UJk=";
-  };
-
-  meta = {
-    description = "Semantic highlighter for Idris code";
-    homepage = "https://github.com/david-christiansen/idris-code-highlighter";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/idrisscript.nix b/pkgs/development/idris-modules/idrisscript.nix
deleted file mode 100644
index 3fade257ed5d..000000000000
--- a/pkgs/development/idris-modules/idrisscript.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "idrisscript";
-  version = "2017-07-01";
-
-  src = fetchFromGitHub {
-    owner = "idris-hackers";
-    repo = "IdrisScript";
-    rev = "4bb7019182392f24d2246a3e616f829156c8f091";
-    hash = "sha256-ziXEj83PD2BJr4vAwwUZp1KiHtftTFueJZhjKKB9kRw=";
-  };
-
-  meta = {
-    description = "FFI Bindings to interact with the unsafe world of JavaScript";
-    homepage = "https://github.com/idris-hackers/IdrisScript";
-    license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/ipkgparser.nix b/pkgs/development/idris-modules/ipkgparser.nix
deleted file mode 100644
index 3be6269d1802..000000000000
--- a/pkgs/development/idris-modules/ipkgparser.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  effects,
-  lightyear,
-  lib,
-}:
-build-idris-package {
-  pname = "ipkgparser";
-  version = "2017-11-14";
-
-  idrisDeps = [
-    contrib
-    effects
-    lightyear
-  ];
-
-  src = fetchFromGitHub {
-    owner = "emptyflash";
-    repo = "idris-ipkg-parser";
-    rev = "35cc2f54d4f3b3710f637d0a8c897bfbb32fe183";
-    hash = "sha256-WFBO/m354+03PKnr2yqi04rdfocGDdAoO961hl+8w24=";
-  };
-
-  meta = {
-    description = "Parser for Idris iPkg files written in Idris using Lightyear";
-    homepage = "https://github.com/emptyflash/idris-ipkg-parser";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/jheiling-extras.nix b/pkgs/development/idris-modules/jheiling-extras.nix
deleted file mode 100644
index f7e15c9ea65e..000000000000
--- a/pkgs/development/idris-modules/jheiling-extras.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "extras";
-  version = "2018-03-06";
-
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "jheiling";
-    repo = "idris-extras";
-    rev = "20e79087043ddb00301cdc3036964a2b1c5b1c5f";
-    hash = "sha256-QN8iN5EZwWWtAVxqVlADILMmpaZmW86nPWxmrvZRZEg=";
-  };
-
-  meta = {
-    description = "Some useful functions for Idris";
-    homepage = "https://github.com/jheiling/idris-extras";
-    license = lib.licenses.unlicense;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/jheiling-js.nix b/pkgs/development/idris-modules/jheiling-js.nix
deleted file mode 100644
index 432eef1aa8a4..000000000000
--- a/pkgs/development/idris-modules/jheiling-js.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  jheiling-extras,
-  lib,
-}:
-build-idris-package {
-  pname = "jheiling-js";
-  version = "2016-03-09";
-
-  ipkgName = "js";
-  idrisDeps = [
-    contrib
-    jheiling-extras
-  ];
-
-  src = fetchFromGitHub {
-    owner = "jheiling";
-    repo = "idris-js";
-    rev = "59763cd0c9715a9441931ae1077e501bb2ec6020";
-    hash = "sha256-O02O3gAe5BW2wW1Dq7wmVNx3bFMRJ1BcdswU+DXvd9c=";
-  };
-
-  meta = {
-    description = "Js library for Idris";
-    homepage = "https://github.com/jheiling/idris-js";
-    license = lib.licenses.unlicense;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/js.nix b/pkgs/development/idris-modules/js.nix
deleted file mode 100644
index 3441dce7def3..000000000000
--- a/pkgs/development/idris-modules/js.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  pruviloj,
-  lib,
-}:
-build-idris-package {
-  pname = "js";
-  version = "2018-11-27";
-
-  idrisDeps = [
-    contrib
-    pruviloj
-  ];
-
-  src = fetchFromGitHub {
-    owner = "rbarreiro";
-    repo = "idrisjs";
-    rev = "1ce91ecec69a7174c20bff927aeac3928a01ed3f";
-    hash = "sha256-ihkjGiOZGQD+pWxKHnL0e6ef2EKsPWshCFj6sxiDkI8=";
-  };
-
-  meta = {
-    description = "Js libraries for idris";
-    homepage = "https://github.com/rbarreiro/idrisjs";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/lens.nix b/pkgs/development/idris-modules/lens.nix
deleted file mode 100644
index 9f0921e6068a..000000000000
--- a/pkgs/development/idris-modules/lens.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  bifunctors,
-  lib,
-}:
-build-idris-package {
-  pname = "lens";
-  version = "2017-09-25";
-
-  idrisDeps = [ bifunctors ];
-
-  src = fetchFromGitHub {
-    owner = "HuwCampbell";
-    repo = "idris-lens";
-    rev = "421aa76c19607693ac2f23003dc0fe82c1a3760a";
-    hash = "sha256-sxpF9jXx+eSC/3HcNEiZXCjxIKlRjyI0Cg+HxjOs1OA=";
-  };
-
-  meta = {
-    description = "van Laarhoven lenses for Idris";
-    homepage = "https://github.com/HuwCampbell/idris-lens";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/lightyear.nix b/pkgs/development/idris-modules/lightyear.nix
deleted file mode 100644
index 7592c96f52bd..000000000000
--- a/pkgs/development/idris-modules/lightyear.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  effects,
-  lib,
-}:
-build-idris-package {
-  pname = "lightyear";
-  version = "2017-09-10";
-
-  idrisDeps = [ effects ];
-
-  src = fetchFromGitHub {
-    owner = "ziman";
-    repo = "lightyear";
-    rev = "f737e25a09c1fe7c5fff063c53bd7458be232cc8";
-    hash = "sha256-SeypsCQe8gepKpL6h85s2hPAzXR8OQWyN7WtC5cyphc=";
-  };
-
-  meta = {
-    description = "Parser combinators for Idris";
-    homepage = "https://github.com/ziman/lightyear";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [
-      siddharthist
-      brainrape
-    ];
-  };
-}
diff --git a/pkgs/development/idris-modules/logic.nix b/pkgs/development/idris-modules/logic.nix
deleted file mode 100644
index 568cb15d4dd0..000000000000
--- a/pkgs/development/idris-modules/logic.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  bifunctors,
-  lib,
-}:
-build-idris-package {
-  pname = "logic";
-  version = "2016-12-02";
-
-  idrisDeps = [ bifunctors ];
-
-  src = fetchFromGitHub {
-    owner = "yurrriq";
-    repo = "idris-logic";
-    rev = "e0bed57e17fde1237fe0358cb77b25f488a04d2f";
-    hash = "sha256-33XqX8IyNt9IryAXTkiLjslD2CACCAcZ5XOHs8ENdk8=";
-  };
-
-  # tests fail
-  doCheck = false;
-
-  meta = {
-    description = "Propositional logic tools, inspired by the Coq standard library";
-    homepage = "https://github.com/yurrriq/idris-logic";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/mapping.nix b/pkgs/development/idris-modules/mapping.nix
deleted file mode 100644
index 5af9d529796e..000000000000
--- a/pkgs/development/idris-modules/mapping.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "mapping";
-  version = "2018-02-27";
-
-  src = fetchFromGitHub {
-    owner = "zaoqi";
-    repo = "Mapping.idr";
-    rev = "4f226933d4491b8fd09f9d9a7b862c0cc646b936";
-    hash = "sha256-qjEytXLxsGu7DJ23VEgAfbzWemob1GLJ62BT8eVZc+o=";
-  };
-
-  meta = {
-    description = "Idris mapping library";
-    homepage = "https://github.com/zaoqi/Mapping.idr";
-    license = lib.licenses.agpl3Plus;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/mhd.nix b/pkgs/development/idris-modules/mhd.nix
deleted file mode 100644
index 3600cebecc18..000000000000
--- a/pkgs/development/idris-modules/mhd.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  effects,
-  libmicrohttpd,
-  lib,
-}:
-build-idris-package {
-  pname = "mhd";
-  version = "2016-04-22";
-
-  ipkgName = "MHD";
-  idrisDeps = [
-    contrib
-    effects
-  ];
-
-  extraBuildInputs = [ libmicrohttpd ];
-
-  src = fetchFromGitHub {
-    owner = "colin-adams";
-    repo = "idris-libmicrohttpd";
-    rev = "a8808bc06fa292d4b3389f32cb00716e43122a46";
-    hash = "sha256-pFvy4dLM/z63vIv69zQqevHNHVOmRb1FmZDYNSIOd3M=";
-  };
-
-  meta = {
-    description = "Binding of the GNU libmicrohttpd library to the Idris C backend";
-    homepage = "https://github.com/colin-adams/idris-libmicrohttpd";
-    license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/pacman.nix b/pkgs/development/idris-modules/pacman.nix
deleted file mode 100644
index b3f04797ab9f..000000000000
--- a/pkgs/development/idris-modules/pacman.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  sdl2,
-  lib,
-}:
-build-idris-package {
-  pname = "pacman";
-  version = "2017-11-10";
-
-  idrisDeps = [
-    contrib
-    sdl2
-  ];
-
-  src = fetchFromGitHub {
-    owner = "jdublu10";
-    repo = "pacman";
-    rev = "263ae58aeb5147e2af9cc76411970ccd90fa9121";
-    hash = "sha256-ycbe66Q2VC0QUVG3aJ78fUIwugcH39ZBkUiN6QSLowo=";
-  };
-
-  postUnpack = ''
-    mv source/src/board.idr source/src/Board.idr
-  '';
-
-  meta = {
-    description = "Proof that Idris is pacman complete";
-    homepage = "https://github.com/jdublu10/pacman";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/patricia.nix b/pkgs/development/idris-modules/patricia.nix
deleted file mode 100644
index 5ea9feaa9385..000000000000
--- a/pkgs/development/idris-modules/patricia.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  specdris,
-  lib,
-}:
-build-idris-package {
-  pname = "patricia";
-  version = "2017-10-27";
-
-  idrisDeps = [ specdris ];
-
-  src = fetchFromGitHub {
-    owner = "ChShersh";
-    repo = "idris-patricia";
-    rev = "24724e6d0564f2f813d0d0a58f5c5db9afe35313";
-    hash = "sha256-H3tQ2ffmwTzKjYmlWYZgJLgPR3UfTI4v2nykXCUeeCQ=";
-  };
-
-  meta = {
-    description = "Immutable map from integer keys to values based on patricia tree. Basically persistent array";
-    homepage = "https://github.com/ChShersh/idris-patricia";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/permutations.nix b/pkgs/development/idris-modules/permutations.nix
deleted file mode 100644
index 58eaf401d1be..000000000000
--- a/pkgs/development/idris-modules/permutations.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "permutations";
-  version = "2018-01-19";
-
-  src = fetchFromGitHub {
-    owner = "vmchale";
-    repo = "permutations";
-    rev = "f0de6bc721bb9d31e16f9168ded6eb6e34935881";
-    hash = "sha256-Ouz/+hY4M0pSMLT81Nku2Gr8aShZivsOX585QDz+ObY=";
-  };
-
-  meta = {
-    description = "Type-safe way of working with permutations in Idris";
-    homepage = "https://github.com/vmchale/permutations";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/pfds.nix b/pkgs/development/idris-modules/pfds.nix
deleted file mode 100644
index 406005d353e9..000000000000
--- a/pkgs/development/idris-modules/pfds.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "pfds";
-  version = "2017-09-25";
-
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "timjb";
-    repo = "idris-pfds";
-    rev = "9ba39348adc45388eccf6463855f42b81333620a";
-    hash = "sha256-rgwu0oDuevoCnbthRGA61Hr1KPJFTjHdrA+W92/jeUk=";
-  };
-
-  meta = {
-    description = "Purely functional data structures in Idris";
-    homepage = "https://github.com/timjb/idris-pfds";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/pipes.nix b/pkgs/development/idris-modules/pipes.nix
deleted file mode 100644
index d7755bdd4bb6..000000000000
--- a/pkgs/development/idris-modules/pipes.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "pipes";
-  version = "2017-12-02";
-
-  src = fetchFromGitHub {
-    owner = "QuentinDuval";
-    repo = "IdrisPipes";
-    rev = "888abe405afce42015014899682c736028759d42";
-    hash = "sha256-ejUL9vBtFCEWoljA80I55cvG/fUYyFmXmvR4DN7Hq7c=";
-  };
-
-  meta = {
-    description = "Composable and effectful production, transformation and consumption of streams of data";
-    homepage = "https://github.com/QuentinDuval/IdrisPipes";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/posix.nix b/pkgs/development/idris-modules/posix.nix
deleted file mode 100644
index 7e2463897c81..000000000000
--- a/pkgs/development/idris-modules/posix.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "posix";
-  version = "2017-11-18";
-
-  src = fetchFromGitHub {
-    owner = "idris-hackers";
-    repo = "idris-posix";
-    rev = "1e4787bc4dfcf901f2e1858e5334a6bafa5d27c4";
-    hash = "sha256-q+q3MqKZeYy8Y4gDsBwWwF0uZR5jjfhMmUNsFOwOxZM=";
-  };
-
-  # tests need file permissions
-  doCheck = false;
-
-  meta = {
-    description = "System POSIX bindings for Idris";
-    homepage = "https://github.com/idris-hackers/idris-posix";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/rationals.nix b/pkgs/development/idris-modules/rationals.nix
deleted file mode 100644
index 773fc137036a..000000000000
--- a/pkgs/development/idris-modules/rationals.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "rationals";
-  version = "2017-04-29";
-
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "mcgordonite";
-    repo = "idris-binary-rationals";
-    rev = "0d7010b267662d89e76e2cc8b27fd95ecca009b8";
-    hash = "sha256-OhEL6K4bkJf6DrhlFaJFpybAvtwj26tzl9ljf4kdiTk=";
-  };
-
-  meta = {
-    description = "Idris rational number type built from paths in the Stern Brocot tree";
-    homepage = "https://github.com/mcgordonite/idris-binary-rationals";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/recursion_schemes.nix b/pkgs/development/idris-modules/recursion_schemes.nix
deleted file mode 100644
index ceeee350bf2e..000000000000
--- a/pkgs/development/idris-modules/recursion_schemes.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  free,
-  composition,
-  comonad,
-  bifunctors,
-  hezarfen,
-  lib,
-}:
-build-idris-package {
-  pname = "recursion_schemes";
-  version = "2018-01-19";
-
-  idrisDeps = [
-    free
-    composition
-    comonad
-    bifunctors
-    hezarfen
-  ];
-
-  src = fetchFromGitHub {
-    owner = "vmchale";
-    repo = "recursion_schemes";
-    rev = "6bcbe0da561f461e7a05e29965a18ec9f87f8d82";
-    hash = "sha256-DlYbgRr2yVCGsTsuznIovyBcWI4bb+3wgWc5oLAHfWU=";
-  };
-
-  meta = {
-    description = "Recursion schemes for Idris";
-    homepage = "https://github.com/vmchale/recursion_schemes";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/refined.nix b/pkgs/development/idris-modules/refined.nix
deleted file mode 100644
index 73a1134689b7..000000000000
--- a/pkgs/development/idris-modules/refined.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "refined";
-  version = "2017-12-28";
-
-  ipkgName = "idris-refined";
-
-  src = fetchFromGitHub {
-    owner = "janschultecom";
-    repo = "idris-refined";
-    rev = "e21cdef16106a77b42d193806c1749ba6448a128";
-    hash = "sha256-0B8C3Wl6dzP+iPZgxYIDD/TdE2Vok5JopV/cUJibp6o=";
-  };
-
-  meta = {
-    description = "Port of Scala/Haskell Refined library to Idris";
-    homepage = "https://github.com/janschultecom/idris-refined";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/sdl2.nix b/pkgs/development/idris-modules/sdl2.nix
deleted file mode 100644
index b1823367d43c..000000000000
--- a/pkgs/development/idris-modules/sdl2.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  effects,
-  lib,
-  pkg-config,
-  SDL2,
-  SDL2_gfx,
-}:
-build-idris-package rec {
-  pname = "sdl2";
-  version = "0.1.1";
-
-  idrisDeps = [ effects ];
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  extraBuildInputs = [
-    SDL2
-    SDL2_gfx
-  ];
-
-  prePatch = "patchShebangs .";
-
-  src = fetchFromGitHub {
-    owner = "steshaw";
-    repo = "idris-sdl2";
-    rev = version;
-    hash = "sha256-ilDYSWIyJLG1Obs1+0udvyt+FJZN99PYZo0A7j+1VMs=";
-  };
-
-  meta = {
-    description = "SDL2 binding for Idris";
-    homepage = "https://github.com/steshaw/idris-sdl2";
-    maintainers = with lib.maintainers; [
-      brainrape
-      steshaw
-    ];
-  };
-}
diff --git a/pkgs/development/idris-modules/semidirect.nix b/pkgs/development/idris-modules/semidirect.nix
deleted file mode 100644
index d2cbcb575f63..000000000000
--- a/pkgs/development/idris-modules/semidirect.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  patricia,
-  lib,
-}:
-build-idris-package {
-  pname = "semidirect";
-  version = "2018-07-02";
-
-  idrisDeps = [
-    contrib
-    patricia
-  ];
-
-  src = fetchFromGitHub {
-    owner = "clayrat";
-    repo = "idris-semidirect";
-    rev = "e19c58f7a25c53bba2ab058821e038bae3c093d2";
-    hash = "sha256-NLMZ72BigVXJAaP4jzWRGI5nEXGY8IsOHXtNMn7KAgU=";
-  };
-
-  meta = {
-    description = "Semidirect products in Idris";
-    homepage = "https://github.com/clayrat/idris-semidirect";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/setoids.nix b/pkgs/development/idris-modules/setoids.nix
deleted file mode 100644
index 849517826a19..000000000000
--- a/pkgs/development/idris-modules/setoids.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "setoids";
-  version = "2018-06-18";
-
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "danilkolikov";
-    repo = "setoids";
-    rev = "41b4af3b1a537d9471107a639ad77c7abee2de18";
-    hash = "sha256-O9j46addbhXFxZWl2+1I6sgjNrNFX3pty3aboFN5gTo=";
-  };
-
-  meta = {
-    description = "Idris proofs for extensional equalities";
-    homepage = "https://github.com/danilkolikov/setoids";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/smproc.nix b/pkgs/development/idris-modules/smproc.nix
deleted file mode 100644
index 7824883ed1d6..000000000000
--- a/pkgs/development/idris-modules/smproc.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "smproc";
-  version = "2018-02-08";
-
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "jameshaydon";
-    repo = "smproc";
-    rev = "b292d6c94fe005bcd984b8e5134b6f99933aa0af";
-    hash = "sha256-NnSFlEx0fB0QdqPUP2nnf30d7UJP82v+25k3MZRQ+Ak=";
-  };
-
-  meta = {
-    description = "Well-typed symmetric-monoidal category of concurrent processes";
-    homepage = "https://github.com/jameshaydon/smproc";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/snippets.nix b/pkgs/development/idris-modules/snippets.nix
deleted file mode 100644
index 875d34956e04..000000000000
--- a/pkgs/development/idris-modules/snippets.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "snippets";
-  version = "2018-03-17";
-
-  ipkgName = "idris-snippets";
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "palladin";
-    repo = "idris-snippets";
-    rev = "c26d6f5ffc1cc0456279f5ac74fec5af8c09025e";
-    hash = "sha256-VsJKutDmGPpAqssrAbLQOXVDU5QCSK9d5MMqbyb7nu8=";
-  };
-
-  meta = {
-    description = "Collection of Idris snippets";
-    homepage = "https://github.com/palladin/idris-snippets";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/software_foundations.nix b/pkgs/development/idris-modules/software_foundations.nix
deleted file mode 100644
index bf3e282c9f9f..000000000000
--- a/pkgs/development/idris-modules/software_foundations.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  pruviloj,
-  lib,
-}:
-build-idris-package {
-  pname = "software_foundations";
-  version = "2017-11-04";
-
-  idrisDeps = [ pruviloj ];
-
-  src = fetchFromGitHub {
-    owner = "idris-hackers";
-    repo = "software-foundations";
-    rev = "eaa63d1a572c78e7ce68d27fd49ffdc01457e720";
-    hash = "sha256-riMBWi+PwjTCG0woQTTeeTB9ZlxFBQKgGjnYdDqocuY=";
-  };
-
-  meta = {
-    description = "Code for Software Foundations in Idris";
-    homepage = "https://github.com/idris-hackers/software-foundations";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/tap.nix b/pkgs/development/idris-modules/tap.nix
deleted file mode 100644
index eecb337f9307..000000000000
--- a/pkgs/development/idris-modules/tap.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "tap";
-  version = "2017-04-08";
-
-  ipkgName = "TAP";
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "ostera";
-    repo = "tap-idris";
-    rev = "0d019333e1883c1d60e151af1acb02e2b531e72f";
-    hash = "sha256-uv8EKc1s8+cp8gfy8a9aRwavdoU203tyQrsnvGOtFDo=";
-  };
-
-  meta = {
-    description = "Simple TAP producer and consumer/reporter for Idris";
-    homepage = "https://github.com/ostera/tap-idris";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/test.nix b/pkgs/development/idris-modules/test.nix
deleted file mode 100644
index ffa272b875b0..000000000000
--- a/pkgs/development/idris-modules/test.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  effects,
-  lib,
-}:
-build-idris-package {
-  pname = "test";
-  version = "2017-03-30";
-
-  idrisDeps = [ effects ];
-
-  src = fetchFromGitHub {
-    owner = "jfdm";
-    repo = "idris-testing";
-    rev = "604d56f77054931b21975198be669e22427b1f52";
-    hash = "sha256-odDMMbQNZ9mXKAMqMiu+SMufVncvjib/BY2bLoeGvt4=";
-  };
-
-  doCheck = false;
-
-  meta = {
-    description = "Testing Utilities for Idris programs";
-    homepage = "https://github.com/jfdm/idris-testing";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/tlhydra.nix b/pkgs/development/idris-modules/tlhydra.nix
deleted file mode 100644
index 15149a92224b..000000000000
--- a/pkgs/development/idris-modules/tlhydra.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  effects,
-  contrib,
-  lightyear,
-  lib,
-}:
-build-idris-package {
-  pname = "tlhydra";
-  version = "2017-13-26";
-
-  idrisDeps = [
-    effects
-    contrib
-    lightyear
-  ];
-
-  src = fetchFromGitHub {
-    owner = "Termina1";
-    repo = "tlhydra";
-    rev = "3fc9049447d9560fe16f4d36a2f2996494ac2b33";
-    hash = "sha256-sHrgh3O/K92ifdXpbsS377jJjAV7cKD4BmBfH9hib/g=";
-  };
-
-  meta = {
-    description = "Idris parser and serializer/deserealizer for TL language";
-    homepage = "https://github.com/Termina1/tlhydra";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/tomladris.nix b/pkgs/development/idris-modules/tomladris.nix
deleted file mode 100644
index 736f7d349199..000000000000
--- a/pkgs/development/idris-modules/tomladris.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lightyear,
-  lib,
-}:
-build-idris-package {
-  pname = "tomladris";
-  version = "2017-11-14";
-
-  idrisDeps = [
-    lightyear
-    contrib
-  ];
-
-  src = fetchFromGitHub {
-    owner = "emptyflash";
-    repo = "tomladris";
-    rev = "0fef663e20528c455f410f01124c8e3474a96606";
-    hash = "sha256-XP8hw9Ycg/Cpq1xylBIaiHRcMcm6ZP0fvaaMrBdgDig=";
-  };
-
-  meta = {
-    description = "TOML parser for Idris";
-    homepage = "https://github.com/emptyflash/tomladris";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      siddharthist
-      brainrape
-    ];
-  };
-}
diff --git a/pkgs/development/idris-modules/tp.nix b/pkgs/development/idris-modules/tp.nix
deleted file mode 100644
index 4ba92fbec87e..000000000000
--- a/pkgs/development/idris-modules/tp.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "tp";
-  version = "2017-08-15";
-
-  src = fetchFromGitHub {
-    owner = "superfunc";
-    repo = "tp";
-    rev = "ef59ccf355ae462bd4f55d596e6d03a9376b67b2";
-    hash = "sha256-H0XGc9ZSIDfSeOVbr7H3m5yvAS/Dop4CeQ63UDcmIqk=";
-  };
-
-  # tests fail with permission error
-  doCheck = false;
-
-  meta = {
-    description = "Strongly Typed Paths for Idris";
-    homepage = "https://github.com/superfunc/tp";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/tparsec.nix b/pkgs/development/idris-modules/tparsec.nix
deleted file mode 100644
index 64f38c039915..000000000000
--- a/pkgs/development/idris-modules/tparsec.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "tparsec";
-  version = "2020-02-11";
-
-  ipkgName = "TParsec";
-
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "gallais";
-    repo = "idris-tparsec";
-    rev = "943c64dfcb4e1582696f68312fad88145dc3a8e4";
-    hash = "sha256-vZpP3McEXoe8QaSWfVeiUG2mXsZGNRVSjfyKDp2a0F8=";
-  };
-
-  meta = {
-    description = "TParsec - Total Parser Combinators in Idris";
-    homepage = "https://github.com/gallais/idris-tparsec";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/transducers.nix b/pkgs/development/idris-modules/transducers.nix
deleted file mode 100644
index a849b26ab229..000000000000
--- a/pkgs/development/idris-modules/transducers.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "transducers";
-  version = "2017-07-28";
-
-  src = fetchFromGitHub {
-    owner = "QuentinDuval";
-    repo = "IdrisReducers";
-    rev = "2947ffa3559b642baeb3e43d7bb382e16bd073a8";
-    hash = "sha256-2bEKrahrAkf+GCBhbiiR75bLfwoh45qS2nWEYMtd63M=";
-  };
-
-  meta = {
-    description = "Composable algorithmic transformation";
-    homepage = "https://github.com/QuentinDuval/IdrisReducers";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/trees.nix b/pkgs/development/idris-modules/trees.nix
deleted file mode 100644
index 83a05372c337..000000000000
--- a/pkgs/development/idris-modules/trees.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  bi,
-  lib,
-}:
-build-idris-package {
-  pname = "trees";
-  version = "2018-03-19";
-
-  idrisDeps = [
-    contrib
-    bi
-  ];
-
-  src = fetchFromGitHub {
-    owner = "clayrat";
-    repo = "idris-trees";
-    rev = "dc17f9598bd78ec2b283d91b3c58617960d88c85";
-    hash = "sha256-nHf+xiYf+GFerPj2yp5UhvBfyO+pRiRm+4ThclAyd7A=";
-  };
-
-  meta = {
-    description = "Trees in Idris";
-    homepage = "https://github.com/clayrat/idris-trees";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/union_type.nix b/pkgs/development/idris-modules/union_type.nix
deleted file mode 100644
index a78064021951..000000000000
--- a/pkgs/development/idris-modules/union_type.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "union_type";
-  version = "2018-01-30";
-
-  src = fetchFromGitHub {
-    owner = "berewt";
-    repo = "UnionType";
-    rev = "f7693036237585fe324a815a96ad101d9659c689";
-    hash = "sha256-R68cHu3QrDikgPBdgJ4tkQ/ApzJEovCkC14oOQeAwM8=";
-  };
-
-  meta = {
-    description = "UnionType in Idris";
-    homepage = "https://github.com/berewt/UnionType";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/vdom.nix b/pkgs/development/idris-modules/vdom.nix
deleted file mode 100644
index f7c32a73b164..000000000000
--- a/pkgs/development/idris-modules/vdom.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  lib,
-}:
-build-idris-package {
-  pname = "vdom";
-  version = "0.6.0";
-
-  ipkgName = "idris-vdom";
-
-  src = fetchFromGitHub {
-    owner = "brandondyck";
-    repo = "idris-vdom";
-    rev = "ff32c14feeac937f7418830a9a3463cd9582be8a";
-    hash = "sha256-bk+hh+6h0Isc4lCmuyzj8+1j/Zld/WZKuRnW23BQNCo=";
-  };
-
-  meta = {
-    description = "Virtual DOM in pure Idris";
-    homepage = "https://github.com/brandondyck/idris-vdom";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/vecspace.nix b/pkgs/development/idris-modules/vecspace.nix
deleted file mode 100644
index 52c7385765bf..000000000000
--- a/pkgs/development/idris-modules/vecspace.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lib,
-}:
-build-idris-package {
-  pname = "vecspace";
-  version = "2018-01-12";
-
-  idrisDeps = [ contrib ];
-
-  src = fetchFromGitHub {
-    owner = "clayrat";
-    repo = "idris-vecspace";
-    rev = "6830fa13232f25e9874b3f857b79508b5f82cb99";
-    hash = "sha256-Ak/+4wagrE4cL7hALQA8XxCgwH0CY2/pgZ6uX1kyn7c=";
-  };
-
-  meta = {
-    description = "Abstract vector spaces in Idris";
-    homepage = "https://github.com/clayrat/idris-vecspace";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/webgl.nix b/pkgs/development/idris-modules/webgl.nix
deleted file mode 100644
index c355894053de..000000000000
--- a/pkgs/development/idris-modules/webgl.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  idrisscript,
-  lib,
-}:
-build-idris-package {
-  pname = "webgl";
-  version = "2017-05-08";
-
-  idrisDeps = [ idrisscript ];
-
-  src = fetchFromGitHub {
-    owner = "pierrebeaucamp";
-    repo = "idris-webgl";
-    rev = "1b4ee00a06b0bccfe33eea0fa8f068cdae690e9e";
-    hash = "sha256-pg0re/hJqWz8aMq2uRCzOhYL7hYeLZ+HBW2Mi+QV9CQ=";
-  };
-
-  meta = {
-    description = "Idris library to interact with WebGL";
-    homepage = "https://github.com/pierrebeaucamp/idris-webgl";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/wyvern.nix b/pkgs/development/idris-modules/wyvern.nix
deleted file mode 100644
index 1f205ee5d22c..000000000000
--- a/pkgs/development/idris-modules/wyvern.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  effects,
-  lib,
-}:
-build-idris-package {
-  pname = "wyvern";
-  version = "2017-06-26";
-
-  idrisDeps = [
-    contrib
-    effects
-  ];
-
-  src = fetchFromGitHub {
-    owner = "ericqweinstein";
-    repo = "wyvern";
-    rev = "b9e3e5747c5b23608c6ed5e2ccf43b86caa04292";
-    hash = "sha256-Ak6UoDhRvtvEoBYg6k9x9iRjGw321+D/AAnEw0tyMH4=";
-  };
-
-  postUnpack = ''
-    sed -i "s/Wyvern.Core/Wyvern.Main/g" source/src/Wyvern.idr
-  '';
-
-  meta = {
-    description = "Little web server written in Idris";
-    homepage = "https://github.com/ericqweinstein/wyvern";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/xhr.nix b/pkgs/development/idris-modules/xhr.nix
deleted file mode 100644
index ffc6ad968385..000000000000
--- a/pkgs/development/idris-modules/xhr.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  idrisscript,
-  lib,
-}:
-build-idris-package {
-  pname = "xhr";
-  version = "2017-04-22";
-
-  idrisDeps = [ idrisscript ];
-
-  src = fetchFromGitHub {
-    owner = "pierrebeaucamp";
-    repo = "idris-xhr";
-    rev = "fb32a748ccdb9070de3f2d6048564e34c064b362";
-    hash = "sha256-2Tpv+89sw/oIT6yW31XgkmaCu3+4iwV462TlnZWtB1A=";
-  };
-
-  meta = {
-    description = "Idris library to interact with xhr";
-    homepage = "https://github.com/pierrebeaucamp/idris-xhr";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/yaml.nix b/pkgs/development/idris-modules/yaml.nix
deleted file mode 100644
index 59daf2395ebd..000000000000
--- a/pkgs/development/idris-modules/yaml.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  contrib,
-  lightyear,
-  lib,
-}:
-build-idris-package {
-  pname = "yaml";
-  version = "2018-01-25";
-
-  ipkgName = "Yaml";
-  idrisDeps = [
-    contrib
-    lightyear
-  ];
-
-  src = fetchFromGitHub {
-    owner = "Heather";
-    repo = "Idris.Yaml";
-    rev = "5afa51ffc839844862b8316faba3bafa15656db4";
-    hash = "sha256-h28F9EEPuvab6zrfeE+0k1XGQJGwINnsJEG8yjWIl7w=";
-  };
-
-  meta = {
-    description = "Idris YAML lib";
-    homepage = "https://github.com/Heather/Idris.Yaml";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
diff --git a/pkgs/development/idris-modules/yampa.nix b/pkgs/development/idris-modules/yampa.nix
deleted file mode 100644
index fc5157322dd5..000000000000
--- a/pkgs/development/idris-modules/yampa.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  build-idris-package,
-  fetchFromGitHub,
-  bifunctors,
-  lib,
-}:
-build-idris-package {
-  pname = "yampa";
-  version = "2016-07-05";
-
-  ipkgName = "idris-yampa";
-  idrisDeps = [ bifunctors ];
-
-  src = fetchFromGitHub {
-    owner = "BartAdv";
-    repo = "idris-yampa";
-    rev = "2120dffb3ea0de906ba2b40080956c900457cf33";
-    hash = "sha256-prMIO+Z0xQ16QLk9wDAZdX1RzIsxvZp/e0rvdX9J5H4=";
-  };
-
-  meta = {
-    description = "Idris implementation of Yampa FRP library as described in Reactive Programming through Dependent Types";
-    homepage = "https://github.com/BartAdv/idris-yampa";
-    maintainers = [ lib.maintainers.brainrape ];
-  };
-}
