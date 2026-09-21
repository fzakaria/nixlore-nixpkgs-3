From: "Quoc Anh Nguyen" <nguyen@qa.id.vn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] bash: disable CoreFoundation in bundled gettext on darwin
Date: Mon, 21 Sep 2026 11:38:24 +0000
Message-ID: <565511.patch.2d2bc0195d42@nixpkgs.nixlore.dev>
In-Reply-To: <565511@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511/commits/2d2bc0195d42df1d6d5f116ab1863ccdd0db0bb7
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled gettext's setlocale() override queries CoreFoundation for
the macOS UI language. CoreFoundation is not fork-safe, so `LANG=C read`
in a forked-but-not-exec'd subshell (as stdenv's isELF/isMachO/isScript
do inside fixup hooks' `find | while` loops) can segfault inside
CFPreferences.

Force the gettext CF probes to "no" instead of passing --disable-nls, so
bash keeps translations and only loses the fallback to the macOS
language setting when no LANG/LC_* is set.

Assisted-by: Claude Code (Opus 5.5)
---
 pkgs/shells/bash/5.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index ced1506ed373..72eddef1204e 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -135,6 +135,22 @@ lib.warnIf (withDocs != null)
         [
           "--disable-nls"
         ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # The bundled gettext's setlocale() override queries CoreFoundation
+      # (CFLocaleCopyPreferredLanguages / CFPreferencesCopyAppValue) for the
+      # macOS UI language. CoreFoundation is not fork-safe, so a `VAR=value cmd`
+      # temporary assignment in a forked-but-not-exec'd subshell re-enters
+      # setlocale() on teardown and can fault inside CFPreferences. stdenv's
+      # isELF/isMachO/isScript do exactly that (`LANG=C read ...`) inside the
+      # `find | while` loops fixup hooks use. Disabling only the CF probes keeps
+      # NLS while dropping the CoreFoundation dependency.
+      #
+      # This can be dropped once it is fixed upstream:
+      #   gettext: https://lists.gnu.org/archive/html/bug-gettext/2026-11/msg00001.html
+      #   bash: https://lists.gnu.org/archive/html/bug-bash/2026-11/msg00004.html
+      "gt_cv_func_CFLocaleCopyPreferredLanguages=no"
+      "gt_cv_func_CFPreferencesCopyAppValue=no"
+    ]
     ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
       # /dev/fd is optional on FreeBSD. we need it to work when built on a system
       # with it and transferred to a system without it! This includes linux cross.
