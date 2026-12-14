From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] nixos/security.wrappers: deny more env vars
Date: Mon, 14 Dec 2026 21:11:01 +0000
Message-ID: <602491.patch.08c9841bdb56@nixpkgs.nixlore.dev>
In-Reply-To: <602491@nixpkgs.nixlore.dev>
References: <602491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602491/commits/08c9841bdb56982424585e6265b49a1381ba3b50
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211101.JErVlV8QYbJP1ZBizhJJkQ4Edfud87pDJ4mp-2C3Ia4@z>

Temporary fix for CVE-2026-136270 until an updated glibc containing the
upstream fix [1] reaches channels.

Includes workaround for GHSA-vhrm-pp68-rpx3, though this should be
considered a last safety net, not a proper fix.

[1] https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=360590d3b2339f1418e82806c334a3dffc7313e7

(cherry picked from commit b3957d1c055d56b3af120ac55bb4cb6e4c4550af)
---
 nixos/modules/security/wrappers/wrapper.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
index c2fd8a02a193..a9bb336ff54d 100644
--- a/nixos/modules/security/wrappers/wrapper.c
+++ b/nixos/modules/security/wrappers/wrapper.c
@@ -159,6 +159,12 @@ static int make_caps_ambient(const char *self_path) {
 // Except for MALLOC_CHECK_ (which is marked SXID_ERASE), these are all
 // marked SXID_IGNORE (ignored in secure mode), so even the glibc version
 // of this wrapper would leave them intact.
+//
+// OUTPUT_CHARSET is masked here until glibc releases with a fix for CVE-2026-136270,
+// containing https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=360590d3b2339f1418e82806c334a3dffc7313e7
+//
+// Python, Bash or Perl should *never* be the target of our security wrappers.
+// We mask the most common env vars here just as a precaution, this behavior should not be relied upon.
 #define UNSECURE_ENVVARS_TUNABLES \
     "MALLOC_CHECK_\0" \
     "MALLOC_TOP_PAD_\0" \
@@ -167,7 +173,11 @@ static int make_caps_ambient(const char *self_path) {
     "MALLOC_TRIM_THRESHOLD_\0" \
     "MALLOC_MMAP_MAX_\0" \
     "MALLOC_ARENA_MAX\0" \
-    "MALLOC_ARENA_TEST\0"
+    "MALLOC_ARENA_TEST\0" \
+    "OUTPUT_CHARSET\0" \
+    "PYTHONPATH\0" \
+    "BASH_ENV\0" \
+    "PERL5LIB\0"
 
 int main(int argc, char **argv) {
     int debug = getenv(wrapper_debug) != NULL;
