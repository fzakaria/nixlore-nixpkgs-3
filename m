From: "ekzyis" <ramdip.singhgill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] aflplusplus: backport frameshift unit test fix
Date: Sat, 26 Dec 2026 02:43:36 +0000
Message-ID: <607477.patch.272e214d08b7@nixpkgs.nixlore.dev>
In-Reply-To: <607477@nixpkgs.nixlore.dev>
References: <607477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607477/commits/272e214d08b73d14c41fa00b7d2e75eb5a60a2ab
X-GitHub-Login: ekzyis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lightweight_run() runs the target with the full exec_tmout instead of
capping it at the remaining stage deadline, but the 5.03c unit test
still asserts the capped value. Upstream fixed the assertion after the
release.
---
 pkgs/tools/security/aflplusplus/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
index 3178ca386687..453b17e02c66 100644
--- a/pkgs/tools/security/aflplusplus/default.nix
+++ b/pkgs/tools/security/aflplusplus/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   stdenvNoCC,
   fetchFromGitHub,
+  fetchpatch,
   callPackage,
   makeWrapper,
   clang,
@@ -96,6 +97,11 @@ let
       # otherwise overwrite the CC exported by the cc-wrapper setup hook and
       # break the value-profile build guard test that links with plain $CC
       ./test-shmem-local-cc.patch
+      (fetchpatch {
+        name = "fix-unit-test-for-frameshift.patch";
+        url = "https://github.com/AFLplusplus/AFLplusplus/commit/e045c646673f67628b3bbef2ee7306ac240a3c60.patch";
+        hash = "sha256-D7YZOvTqizbYyeKokHUF+XjN5QEnXMJD9yW3TbqN+FI=";
+      })
     ]
     ++ lib.optionals withNyx [
       # We build nyx mode dependencies ourselves, so this patch skips
