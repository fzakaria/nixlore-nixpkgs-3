From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mtools: fix darwin build
Date: Mon, 19 Nov 2018 07:19:02 +0000
Message-ID: <50681.patch.47a239a240a1@nixpkgs.nixlore.dev>
In-Reply-To: <50681@nixpkgs.nixlore.dev>
References: <50681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50681/commits/47a239a240a1362d5f637684c9181306e7fd8869
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mtools/default.nix             |  3 ++-
 .../mtools/fix-dos_to_wchar-declaration.patch         | 11 +++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/filesystems/mtools/fix-dos_to_wchar-declaration.patch

diff --git a/pkgs/tools/filesystems/mtools/default.nix b/pkgs/tools/filesystems/mtools/default.nix
index 94769723969b..1cbe48ecee54 100644
--- a/pkgs/tools/filesystems/mtools/default.nix
+++ b/pkgs/tools/filesystems/mtools/default.nix
@@ -10,7 +10,8 @@ stdenv.mkDerivation rec {
 
   # Prevents errors such as "mainloop.c:89:15: error: expected ')'"
   # Upstream issue https://lists.gnu.org/archive/html/info-mtools/2014-02/msg00000.html
-  patches = stdenv.lib.optional stdenv.isDarwin ./UNUSED-darwin.patch;
+  patches = [ ./fix-dos_to_wchar-declaration.patch ] ++
+    stdenv.lib.optional stdenv.isDarwin ./UNUSED-darwin.patch;
 
   # fails to find X on darwin
   configureFlags = stdenv.lib.optional stdenv.isDarwin "--without-x";
diff --git a/pkgs/tools/filesystems/mtools/fix-dos_to_wchar-declaration.patch b/pkgs/tools/filesystems/mtools/fix-dos_to_wchar-declaration.patch
new file mode 100644
index 000000000000..576a14b1cb46
--- /dev/null
+++ b/pkgs/tools/filesystems/mtools/fix-dos_to_wchar-declaration.patch
@@ -0,0 +1,11 @@
+--- mtools-4.0.20.org/charsetConv.c	2018-11-19 10:16:14.183820865 +0000
++++ mtools-4.0.20/charsetConv.c	2018-11-19 10:15:39.808451465 +0000
+@@ -266,7 +266,7 @@
+ 	free(cp);
+ }
+ 
+-int dos_to_wchar(doscp_t *cp, char *dos, wchar_t *wchar, size_t len)
++int dos_to_wchar(doscp_t *cp, const char *dos, wchar_t *wchar, size_t len)
+ {
+ 	int i;
+ 
