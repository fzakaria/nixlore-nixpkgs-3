From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wrappers: remove OUTPUT_CHARSET from UNSECURE_ENVVARS_TUNABLES
Date: Wed, 23 Dec 2026 12:54:37 +0000
Message-ID: <606400.patch.3f8d30afbb6d@nixpkgs.nixlore.dev>
In-Reply-To: <606400@nixpkgs.nixlore.dev>
References: <606400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606400/commits/3f8d30afbb6d51a854c739bf61153db4204e2661
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous commit bumps glibc to take care of this on its own already.

(cherry picked from commit d80fb7ed7a1846797248a23168a35dc472b31089)
---
 nixos/modules/security/wrappers/wrapper.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
index a9bb336ff54d..b012c037210c 100644
--- a/nixos/modules/security/wrappers/wrapper.c
+++ b/nixos/modules/security/wrappers/wrapper.c
@@ -160,9 +160,6 @@ static int make_caps_ambient(const char *self_path) {
 // marked SXID_IGNORE (ignored in secure mode), so even the glibc version
 // of this wrapper would leave them intact.
 //
-// OUTPUT_CHARSET is masked here until glibc releases with a fix for CVE-2026-136270,
-// containing https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=360590d3b2339f1418e82806c334a3dffc7313e7
-//
 // Python, Bash or Perl should *never* be the target of our security wrappers.
 // We mask the most common env vars here just as a precaution, this behavior should not be relied upon.
 #define UNSECURE_ENVVARS_TUNABLES \
@@ -174,7 +171,6 @@ static int make_caps_ambient(const char *self_path) {
     "MALLOC_MMAP_MAX_\0" \
     "MALLOC_ARENA_MAX\0" \
     "MALLOC_ARENA_TEST\0" \
-    "OUTPUT_CHARSET\0" \
     "PYTHONPATH\0" \
     "BASH_ENV\0" \
     "PERL5LIB\0"
