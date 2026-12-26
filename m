From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sqlite: 3.54.1 -> 3.55.0
Date: Sat, 26 Dec 2026 15:36:11 +0000
Message-ID: <607677.patch.17c9752c6aea@nixpkgs.nixlore.dev>
In-Reply-To: <607677@nixpkgs.nixlore.dev>
References: <607677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607677/commits/17c9752c6aeafd65088e92bea2ed26cc2c6ff80d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://www.sqlite.org/releaselog/3_55_0.html
diff: https://sqlite.org/src/timeline?from=version-3.54.1&to=version-3.55.0&y=ci
(cherry picked from commit ff8aac2cb05617059ff8abfa68028ce6ab884d00)
---
 pkgs/development/libraries/sqlite/default.nix | 38 ++-----------------
 1 file changed, 3 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 874a6d1330fe..cedfce469096 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -36,15 +36,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sqlite${lib.optionalString interactive "-interactive"}";
-  version = "3.54.1";
+  version = "3.55.0";
 
   src = fetchurl {
     url = "https://sqlite.org/2026/sqlite-src-${archiveVersion finalAttrs.version}.zip";
-    hash = "sha256-OH5/bK1Hl7F4SMB9RT3GYGkXuzVqbP5aOrr9OMJAxxs=";
+    hash = "sha256-JTKYszC7XHgDXbMzRhC3qtPwP5L2B5pmerItWOPJGo8=";
   };
   docsrc = fetchurl {
     url = "https://sqlite.org/2026/sqlite-doc-${archiveVersion finalAttrs.version}.zip";
-    hash = "sha256-6fY0rCikx7SPXDieSwjAOWVOwUh1EgkrMwzPz9wIFuA=";
+    hash = "sha256-9FwzSyqjdXdpQg1qAUTNysuEo9MK/PsRsR/0TGqHuFg=";
   };
 
   outputs = [
@@ -65,38 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     tcl
   ];
 
-  patches = [
-    # Fix fts3corrupt4.test failure on big-endian
-    # https://sqlite.org/forum/forumpost/40492f69f7
-    # Doesn't seem to have been submitted yet :(
-    (fetchurl {
-      url = "https://src.fedoraproject.org/rpms/sqlite/raw/faea37529752d0134154f3678443e2822a105834/f/sqlite-3.53.3-fix-fts3corrupt4-test.patch";
-      hash = "sha256-cfwBOomIjm8szInOqKZfg2lmRM9K663ujKR3wVmAtrE=";
-    })
-
-    # CVE-2026-119586, backported by openSUSE
-    # https://sqlite.org/src/info/d684ccc9ec4e41d8
-    (fetchurl {
-      url = "https://build.opensuse.org/public/source/openSUSE:Factory/sqlite3/sqlite-3.54.1-CVE-2026-119586-recover-strip-trailing-sql.patch?rev=180";
-      hash = "sha256-DyHzz+bTMZOIMIdLlQKfwYEzkIalwKV6dN7YSUNwg+M=";
-    })
-    # https://sqlite.org/src/info/f2be7c2a98f2dc65
-    (fetchurl {
-      url = "https://build.opensuse.org/public/source/openSUSE:Factory/sqlite3/sqlite-3.54.1-CVE-2026-119586-recover-safe-mode.patch?rev=180";
-      hash = "sha256-WH3oOdvDqr379IjP9c7+eW5rKvo9YuJ8cMEIbQVHQlY=";
-    })
-    # https://sqlite.org/src/info/d486e997908bbd1b
-    (fetchurl {
-      url = "https://build.opensuse.org/public/source/openSUSE:Factory/sqlite3/sqlite-3.54.1-CVE-2026-119586-safe-mode-hardening.patch?rev=180";
-      hash = "sha256-4tk8k1JWVY8v0lQ2Vj/zPiScShvob+6NmgP3jn0JqQQ=";
-    })
-    # https://sqlite.org/src/info/8981033053d69c0a
-    (fetchurl {
-      url = "https://build.opensuse.org/public/source/openSUSE:Factory/sqlite3/sqlite-3.54.1-CVE-2026-119586-dump-recover-hardening.patch?rev=180";
-      hash = "sha256-mzTIhEfZY0U1UPcw+1We4mfxBhwOUoMEd33tr9Q5ZLE=";
-    })
-  ];
-
   # capi3c.test is a copy of capi3.test, but upstream only disabled the
   # intentional use-after-free cases in the original. They segfault with
   # allocators that return freed memory to the OS eagerly, such as musl's.
