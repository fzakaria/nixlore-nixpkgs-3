From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] treewide: clean up time32 hacks
Date: Thu, 31 Dec 2026 11:25:48 +0000
Message-ID: <609787.patch.665d968fbe82@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/665d968fbe8293bd78c4d86215e30b59e3c21a34
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112548.xMQ3RK92Q7PVzHeZeXGKak9jLD7me8lT-csOy5hv7BQ@z>

---
 .../jq/disable-end-of-epoch-conversion-test.patch | 15 ---------------
 pkgs/by-name/jq/jq/package.nix                    |  9 ---------
 pkgs/by-name/li/libuv/package.nix                 |  4 +---
 .../python-modules/msgspec/default.nix            |  7 -------
 .../python-modules/time-machine/default.nix       |  6 ------
 5 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch

diff --git a/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch b/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch
deleted file mode 100644
index 70917b5cfd29..000000000000
--- a/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/tests/optional.test b/tests/optional.test
-index 77354cc..6cc7c12 100644
---- a/tests/optional.test
-+++ b/tests/optional.test
-@@ -1,10 +1,5 @@
- # See tests/jq.test and the jq manual for more information.
- 
--# Regression test for #3276 (fails on mingw/WIN32)
--fromdate
--"2038-01-19T03:14:08Z"
--2147483648
--
- # %e is not available on mingw/WIN32
- strftime("%A, %B %e, %Y")
- 1435677542.822351
diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index afd26c2c2aed..dbd5d2fe62a6 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -30,15 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
-  patches = lib.optionals stdenv.hostPlatform.is32bit [
-    # needed because epoch conversion test here is right at the end of 32 bit integer space
-    # See also: https://github.com/jqlang/jq/blob/859a8073ee8a21f2133154eea7c2bd5e0d60837f/tests/optional.test#L15-L18
-    # "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64" would be preferable, but breaks with dynamic linking,
-    # unless done globally in stdenv for all of 32 bit.
-    # FIXME(time32)
-    ./disable-end-of-epoch-conversion-test.patch
-  ];
-
   # https://github.com/jqlang/jq/issues/2871
   postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
     substituteInPlace Makefile.am --replace-fail "tests/mantest" "" --replace-fail "tests/optionaltest" ""
diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index 13b9e47ea723..a9d8263b427e 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -137,13 +137,11 @@ stdenv.mkDerivation (finalAttrs: {
         # Aborts (SIGABRT, exit 134)
         "poll_nested_epoll"
       ]
-      ++ lib.optionals (stdenv.hostPlatform.isMusl || stdenv.hostPlatform.is32bit) [
+      ++ lib.optionals stdenv.hostPlatform.isMusl [
         # The expected struct sizes for Linux are recorded against glibc.
         # uv_getnameinfo_t embeds char host[NI_MAXHOST], which is 1025 on
         # glibc but 255 on musl, and musl's pthread types differ in size
         # from glibc's on some architectures (e.g. aarch64).
-        # On 32-bit we also still use 32-bit time/offset.
-        # FIXME(time32)
         "sizeof"
       ]
       ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index 827203933aae..c4a783ad2a9c 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -77,13 +77,6 @@ buildPythonPackage (finalAttrs: {
   # `tests/typing` runs type checkers
   enabledTestPaths = [ "tests/unit" ];
 
-  # FIXME(time32)
-  ${if stdenv.hostPlatform.is32bit then "disabledTests" else null} = [
-    "test_timestamp32_upper"
-    "test_timestamp64_upper"
-    "test_timestamp96_upper"
-  ];
-
   pythonImportsCheck = [ "msgspec" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index 7c9e58202419..9e166059f822 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -52,12 +52,6 @@ buildPythonPackage (finalAttrs: {
     "test_move_to_naive_string_uses_real_local_timezone"
     "test_move_to_unsupported_destination_keeps_timezone"
     "test_naive_datetime_modes"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.is32bit [
-    # FIXME(time32)
-    "distant_destination"
-    "far_future"
-    "test_fuzz"
   ];
 
   pythonImportsCheck = [ "time_machine" ];
