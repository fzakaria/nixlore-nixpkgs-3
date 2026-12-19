From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security.wrappers: deny LOCALE_ARCHIVE env var
Date: Sat, 19 Dec 2026 05:32:58 +0000
Message-ID: <604526.patch.b073d30e519e@nixpkgs.nixlore.dev>
In-Reply-To: <604526@nixpkgs.nixlore.dev>
References: <604526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604526/commits/b073d30e519eccaabdb88e2cf48a3184c98dc1d6
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs patches glibc to allow the locale-archive file to be overridden
using these environment variables, so the LOCALE_ARCHIVE and
LOCALE_ARCHIVE_2_27 environment variables aren't otherwise listed.
The locale-archive parser is not hardened against untrusted content, so
make sure that an untrusted user cannot affect this setting.
---
 nixos/modules/security/wrappers/wrapper.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
index a9bb336ff54d..4c980c11d99a 100644
--- a/nixos/modules/security/wrappers/wrapper.c
+++ b/nixos/modules/security/wrappers/wrapper.c
@@ -160,12 +160,17 @@ static int make_caps_ambient(const char *self_path) {
 // marked SXID_IGNORE (ignored in secure mode), so even the glibc version
 // of this wrapper would leave them intact.
 //
+// LOCALE_ARCHIVE and LOCALE_ARCHIVE_2_27 are added here as these are
+// environment variables added to glibc by nixpkgs in nix-locale-archive.patch.
+//
 // OUTPUT_CHARSET is masked here until glibc releases with a fix for CVE-2026-136270,
 // containing https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=360590d3b2339f1418e82806c334a3dffc7313e7
 //
 // Python, Bash or Perl should *never* be the target of our security wrappers.
 // We mask the most common env vars here just as a precaution, this behavior should not be relied upon.
 #define UNSECURE_ENVVARS_TUNABLES \
+    "LOCALE_ARCHIVE\0" \
+    "LOCALE_ARCHIVE_2_27\0" \
     "MALLOC_CHECK_\0" \
     "MALLOC_TOP_PAD_\0" \
     "MALLOC_PERTURB_\0" \
