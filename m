From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfixtools: patch to work with gcc 6
Date: Mon, 04 Sep 2017 16:58:08 +0000
Message-ID: <28984.patch.0f8e45f3a1a8@nixpkgs.nixlore.dev>
In-Reply-To: <28984@nixpkgs.nixlore.dev>
References: <28984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28984/commits/0f8e45f3a1a89916d0353815096603f7754c7691
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress on: #28643
---
 pkgs/servers/mail/postfix/pfixtools.nix                |  4 +++-
 .../mail/postfix/suppress-nonnull-compare-err.patch    | 10 ++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/mail/postfix/suppress-nonnull-compare-err.patch

diff --git a/pkgs/servers/mail/postfix/pfixtools.nix b/pkgs/servers/mail/postfix/pfixtools.nix
index 6a0d7fb588fd..9faa5dc9226b 100644
--- a/pkgs/servers/mail/postfix/pfixtools.nix
+++ b/pkgs/servers/mail/postfix/pfixtools.nix
@@ -26,7 +26,8 @@ stdenv.mkDerivation {
 
   src = pfixtoolsSrc;
 
-  patches = [ ./0001-Fix-build-with-unbound-1.6.1.patch ];
+  patches = [ ./0001-Fix-build-with-unbound-1.6.1.patch
+              ./suppress-nonnull-compare-err.patch ];
 
   buildInputs = [git gperf pcre unbound libev tokyocabinet pkgconfig bash libsrs2];
 
@@ -49,5 +50,6 @@ stdenv.mkDerivation {
     license = with lib.licenses; [ bsd3 ];
     homepage = https://github.com/Fruneau/pfixtools;
     platforms = stdenv.lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jerith666 ];
   };
 }
diff --git a/pkgs/servers/mail/postfix/suppress-nonnull-compare-err.patch b/pkgs/servers/mail/postfix/suppress-nonnull-compare-err.patch
new file mode 100644
index 000000000000..5f9f63a823c4
--- /dev/null
+++ b/pkgs/servers/mail/postfix/suppress-nonnull-compare-err.patch
@@ -0,0 +1,10 @@
+--- a/common/mk/cflags.mk.orig	2017-09-04 10:32:46.834540915 -0400
++++ b/common/mk/cflags.mk	2017-09-04 10:32:50.168528033 -0400
+@@ -98,6 +98,7 @@
+ CFLAGSBASE += -Wparentheses
+ # warn about missing declarations
+ CFLAGSBASE += -Wmissing-declarations
++CFLAGSBASE += -Wno-error=nonnull-compare
+ 
+ CFLAGS=$(CFLAGSBASE)
+ LDFLAGS=$(LDFLAGSBASE)
