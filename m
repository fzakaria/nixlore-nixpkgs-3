From: "ekzyis" <ramdip.singhgill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] aflplusplus: keep test-shmem.sh from clobbering CC
Date: Sat, 26 Dec 2026 02:43:35 +0000
Message-ID: <607477.patch.0f554e39248a@nixpkgs.nixlore.dev>
In-Reply-To: <607477@nixpkgs.nixlore.dev>
References: <607477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607477/commits/0f554e39248a7eec8183120400faaf19d5c08e25
X-GitHub-Login: ekzyis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test-all.sh sources test-shmem.sh, which assigns CC=../afl-clang-fast
at function scope. In the Nix build CC is exported by the cc-wrapper
setup hook, so the new value reaches test-value-profile.sh. Its build
guard test then links a value-profile object with afl-clang-fast
instead of the plain compiler, which pulls in afl-compiler-rt.o and
fails with duplicate __valueprofile_* definitions instead of the
expected undefined __afl_vp_enabled_ptr.
---
 pkgs/tools/security/aflplusplus/default.nix           |  4 ++++
 .../security/aflplusplus/test-shmem-local-cc.patch    | 11 +++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/tools/security/aflplusplus/test-shmem-local-cc.patch

diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
index 5b86dc7af269..3178ca386687 100644
--- a/pkgs/tools/security/aflplusplus/default.nix
+++ b/pkgs/tools/security/aflplusplus/default.nix
@@ -92,6 +92,10 @@ let
     patches = [
       # skip performance test: it's skipped anyway, but exits with code 1
       ./aflpp-v4.40c.patch
+      # test-all.sh sources test-shmem.sh, whose CC=../afl-clang-fast would
+      # otherwise overwrite the CC exported by the cc-wrapper setup hook and
+      # break the value-profile build guard test that links with plain $CC
+      ./test-shmem-local-cc.patch
     ]
     ++ lib.optionals withNyx [
       # We build nyx mode dependencies ourselves, so this patch skips
diff --git a/pkgs/tools/security/aflplusplus/test-shmem-local-cc.patch b/pkgs/tools/security/aflplusplus/test-shmem-local-cc.patch
new file mode 100644
index 000000000000..d27bf80205c0
--- /dev/null
+++ b/pkgs/tools/security/aflplusplus/test-shmem-local-cc.patch
@@ -0,0 +1,11 @@
+--- a/test/test-shmem.sh
++++ b/test/test-shmem.sh
+@@ -18,7 +18,7 @@
+ 
+ test_shmem() {
+ 
+-  CC=../afl-clang-fast
++  local CC=../afl-clang-fast
+ 
+   test -x "$CC" || {
+     $ECHO "$YELLOW[-] afl-clang-fast not built, skipping"
