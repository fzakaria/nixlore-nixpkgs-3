From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pilot-link: 0.13.0-unstable-2026-04-25 -> 0.15.0, modernize
Date: Sat, 19 Dec 2026 10:40:30 +0000
Message-ID: <604602.patch.dab5016e5a33@nixpkgs.nixlore.dev>
In-Reply-To: <604602@nixpkgs.nixlore.dev>
References: <604602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604602/commits/dab5016e5a332d25096d0308d3cf90c4dc019cf0
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pilot-link/format-string-literals.patch   |  53 ----------
 .../incompatible-pointer-type.patch           |  15 ---
 pkgs/by-name/pi/pilot-link/package.nix        |  22 ++--
 .../pi/pilot-link/pilot-link-png14.patch      | 100 ------------------
 4 files changed, 8 insertions(+), 182 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pilot-link/format-string-literals.patch
 delete mode 100644 pkgs/by-name/pi/pilot-link/incompatible-pointer-type.patch
 delete mode 100644 pkgs/by-name/pi/pilot-link/pilot-link-png14.patch

diff --git a/pkgs/by-name/pi/pilot-link/format-string-literals.patch b/pkgs/by-name/pi/pilot-link/format-string-literals.patch
deleted file mode 100644
index 203c58717abc..000000000000
--- a/pkgs/by-name/pi/pilot-link/format-string-literals.patch
+++ /dev/null
@@ -1,53 +0,0 @@
---- pilot-link/src/pilot-dlpsh.c
-+++ pilot-link/src/pilot-dlpsh.c
-@@ -389,7 +389,7 @@
- 
- 	strftime(timebuf, 80, "Now setting Palm time from desktop to: "
- 			      "%a %b %d %H:%M:%S %Z %Y\n", tm_ptr);
--	printf(timebuf);
-+	printf("%s", timebuf);
- 	gettimeofday(&tv, 0);
- 	ltime = tv.tv_sec + 1;
- 	usleep(1000000 - tv.tv_usec);
---- pilot-link/src/pilot-hinotes.c
-+++ pilot-link/src/pilot-hinotes.c
-@@ -79,9 +79,7 @@
- 		printf("...\n");
- 	else
- 		printf("\n");
--	printf("\n");
--	printf(m.text);
--	printf("\n");
-+	printf("\n%s\n", m.text);
- }
- 
- void write_memo_in_directory(char *dirname, struct HiNoteNote m,
---- pilot-link/src/pilot-xfer.c
-+++ pilot-link/src/pilot-xfer.c
-@@ -2477,8 +2477,7 @@
- 				{
- 					fprintf(stderr, "   ERROR: '%s' is not a directory or does not exist.\n"
- 							"   Please supply a directory name when performing a "
--							"backup or restore and try again.\n\n", dirname);
--					fprintf(stderr,gracias);
-+							"backup or restore and try again.\n\n%s", dirname, gracias);
- 					return 1;
- 				}
- 			}
-@@ -2487,14 +2486,12 @@
- 		case palm_op_list:
- 			if (rargc > 0)
- 			{
--				fprintf(stderr,"   ERROR: Do not pass additional arguments to -busrlLC.\n");
--				fprintf(stderr,gracias);
-+				fprintf(stderr,"   ERROR: Do not pass additional arguments to -busrlLC.\n%s", gracias);
- 				return 1;
- 			}
- 			break;
- 		case palm_op_noop:
--			fprintf(stderr,"   ERROR: Must specify one of -bursimfdlC.\n");
--			fprintf(stderr,gracias);
-+			fprintf(stderr,"   ERROR: Must specify one of -bursimfdlC.\n%s", gracias);
- 			return 1;
- 			break;
- 		case palm_op_merge:
diff --git a/pkgs/by-name/pi/pilot-link/incompatible-pointer-type.patch b/pkgs/by-name/pi/pilot-link/incompatible-pointer-type.patch
deleted file mode 100644
index 114f88cfa537..000000000000
--- a/pkgs/by-name/pi/pilot-link/incompatible-pointer-type.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-Index: pilot-link/src/pilot-read-todos.c
-===================================================================
---- pilot-link/src/pilot-read-todos.c
-+++ pilot-link/src/pilot-read-todos.c
-@@ -216,9 +216,9 @@
- 				break;
- 		}
- 		else {
- 			if (pi_file_read_record
--			    (pif, i, (void *) &ptr, &len, &attr, &category,
-+			    (pif, i, (void *) &ptr, (size_t *) &len, &attr, &category,
- 			     0))
- 				break;
- 
- 			pi_buffer_clear(recbuf);
diff --git a/pkgs/by-name/pi/pilot-link/package.nix b/pkgs/by-name/pi/pilot-link/package.nix
index dab17aea2417..896911515f7e 100644
--- a/pkgs/by-name/pi/pilot-link/package.nix
+++ b/pkgs/by-name/pi/pilot-link/package.nix
@@ -17,26 +17,20 @@
   libusb-compat-0_1,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pilot-link";
-  version = "0.13.0-unstable-2026-04-25";
+  version = "0.15.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "desrod";
     repo = "pilot-link";
-    rev = "fa3c832fb0aabd9465664309168abf278fd38f2a";
-    hash = "sha256-EZwE2iO1QZCzv5uVYTpUaHS9tIlBASs5W8i9f3QV4Ks=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MNckG+l34W7Maw+tQVczTp5aN8XAxPOa4df5TxXPkCQ=";
   };
 
-  # Resolve build issues on modern systems.
-  # https://github.com/desrod/pilot-link/issues/16
-  # https://aur.archlinux.org/packages/pilot-link-git
-  patches = [
-    ./incompatible-pointer-type.patch
-  ]
-  ++ lib.optionals enableConduits [ ./format-string-literals.patch ]
-  ++ lib.optionals enableLibpng [ ./pilot-link-png14.patch ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -66,4 +60,4 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ PapayaJackal ];
   };
-}
+})
diff --git a/pkgs/by-name/pi/pilot-link/pilot-link-png14.patch b/pkgs/by-name/pi/pilot-link/pilot-link-png14.patch
deleted file mode 100644
index 9d753332e830..000000000000
--- a/pkgs/by-name/pi/pilot-link/pilot-link-png14.patch
+++ /dev/null
@@ -1,100 +0,0 @@
-diff -ru pilot-link-0.12.4/src/pilot-read-notepad.c pilot-link-0.12.4.png14/src/pilot-read-notepad.c
---- pilot-link-0.12.4/src/pilot-read-notepad.c	2007-02-05 00:06:02.000000000 +0100
-+++ pilot-link-0.12.4.png14/src/pilot-read-notepad.c	2010-01-17 15:04:33.000000000 +0100
-@@ -39,10 +39,6 @@
- 
- #ifdef HAVE_PNG
- #include "png.h"
--#if (PNG_LIBPNG_VER < 10201)
-- #define png_voidp_NULL (png_voidp)NULL
-- #define png_error_ptr_NULL (png_error_ptr)NULL
--#endif
- #endif
- 
- const char *progname;
-@@ -166,8 +162,8 @@
-    width = n->body.width + 8;
- 
-    png_ptr = png_create_write_struct
--     ( PNG_LIBPNG_VER_STRING, png_voidp_NULL,
--       png_error_ptr_NULL, png_error_ptr_NULL);
-+     ( PNG_LIBPNG_VER_STRING, NULL,
-+       NULL, NULL);
- 
-    if(!png_ptr)
-      return;
-diff -ru pilot-link-0.12.4/src/pilot-read-palmpix.c pilot-link-0.12.4.png14/src/pilot-read-palmpix.c
---- pilot-link-0.12.4/src/pilot-read-palmpix.c	2007-02-05 00:06:03.000000000 +0100
-+++ pilot-link-0.12.4.png14/src/pilot-read-palmpix.c	2010-01-17 15:03:20.000000000 +0100
-@@ -42,10 +42,6 @@
- 
- #ifdef HAVE_PNG
- #include "png.h"
--#if (PNG_LIBPNG_VER < 10201)
-- #define png_voidp_NULL (png_voidp)NULL
-- #define png_error_ptr_NULL (png_error_ptr)NULL
--#endif
- #endif
- 
- const char *progname;
-@@ -223,8 +219,8 @@
- 	png_infop info_ptr;
- 
- 	png_ptr = png_create_write_struct
--		( PNG_LIBPNG_VER_STRING, png_voidp_NULL,
--		png_error_ptr_NULL, png_error_ptr_NULL);
-+		( PNG_LIBPNG_VER_STRING, NULL,
-+		NULL, NULL);
- 
- 	if(!png_ptr)
- 		return;
-diff -ru pilot-link-0.12.4/src/pilot-read-screenshot.c pilot-link-0.12.4.png14/src/pilot-read-screenshot.c
---- pilot-link-0.12.4/src/pilot-read-screenshot.c	2006-11-02 15:54:31.000000000 +0100
-+++ pilot-link-0.12.4.png14/src/pilot-read-screenshot.c	2010-01-17 15:03:52.000000000 +0100
-@@ -40,10 +40,6 @@
- 
- #ifdef HAVE_PNG
- # include "png.h"
--# if (PNG_LIBPNG_VER < 10201)
--#  define png_voidp_NULL (png_voidp)NULL
--#  define png_error_ptr_NULL (png_error_ptr)NULL
--# endif
- #endif
- 
- #define pi_mktag(c1,c2,c3,c4) (((c1)<<24)|((c2)<<16)|((c3)<<8)|(c4))
-@@ -87,8 +83,8 @@
- 		gray_buf = malloc( state->w );
- 
- 	png_ptr = png_create_write_struct
--		(PNG_LIBPNG_VER_STRING, png_voidp_NULL,
--		png_error_ptr_NULL, png_error_ptr_NULL);
-+		(PNG_LIBPNG_VER_STRING, NULL,
-+		NULL, NULL);
- 
- 	if (!png_ptr)
- 		return;
-diff -ru pilot-link-0.12.4/src/pilot-read-veo.c pilot-link-0.12.4.png14/src/pilot-read-veo.c
---- pilot-link-0.12.4/src/pilot-read-veo.c	2007-02-05 00:06:03.000000000 +0100
-+++ pilot-link-0.12.4.png14/src/pilot-read-veo.c	2010-01-17 15:04:14.000000000 +0100
-@@ -41,10 +41,6 @@
- 
- #ifdef HAVE_PNG
- # include "png.h"
--# if (PNG_LIBPNG_VER < 10201)
--#  define png_voidp_NULL (png_voidp)NULL
--#  define png_error_ptr_NULL (png_error_ptr)NULL
--# endif
- #endif
- 
- #define pi_mktag(c1,c2,c3,c4) (((c1)<<24)|((c2)<<16)|((c3)<<8)|(c4))
-@@ -856,8 +852,8 @@
-    png_infop info_ptr;
- 
-    png_ptr = png_create_write_struct
--	 (PNG_LIBPNG_VER_STRING, png_voidp_NULL,
--	  png_error_ptr_NULL, png_error_ptr_NULL);
-+	 (PNG_LIBPNG_VER_STRING, NULL,
-+	  NULL, NULL);
- 
-    if (!png_ptr)
- 	 return;
