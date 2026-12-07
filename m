From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pies: 1.8 -> 1.9
Date: Mon, 07 Dec 2026 21:50:55 +0000
Message-ID: <598960.patch.5b4a5ab6e2af@nixpkgs.nixlore.dev>
In-Reply-To: <598960@nixpkgs.nixlore.dev>
References: <598960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598960/commits/5b4a5ab6e2af762b56305e44071d98067c1e7f82
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/pi/pies/package.nix  |  7 +++----
 pkgs/by-name/pi/pies/stdlib.patch | 24 ------------------------
 2 files changed, 3 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pies/stdlib.patch

diff --git a/pkgs/by-name/pi/pies/package.nix b/pkgs/by-name/pi/pies/package.nix
index 6814af2fbfb0..2e598cd3a2f0 100644
--- a/pkgs/by-name/pi/pies/package.nix
+++ b/pkgs/by-name/pi/pies/package.nix
@@ -8,17 +8,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pies";
-  version = "1.8";
+  version = "1.9";
 
   src = fetchurl {
     url = "mirror://gnu/pies/pies-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-ZSi00WmC6il4+aSohqFKrKjtp6xFXYE7IIRGVwFmHWw=";
+    hash = "sha256-O9mTdS+kefqvGaLgP2E6Z+mJybKkCYDs7WGiW7MdDPM=";
   };
 
   buildInputs = [ libxcrypt ];
 
-  patches = [ ./stdlib.patch ];
-
   postPatch = ''
     substituteInPlace configure \
       --replace-fail "gl_cv_func_memchr_works=\"guessing no\"" "gl_cv_func_memchr_works=yes"
@@ -57,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://www.gnu.org/software/pies/";
     license = lib.licenses.gpl3Plus;
+    mainProgram = "pies";
     platforms = lib.platforms.gnu ++ lib.platforms.linux;
     broken = stdenv.hostPlatform.system == "aarch64-linux";
     maintainers = with lib.maintainers; [ kamadorueda ];
diff --git a/pkgs/by-name/pi/pies/stdlib.patch b/pkgs/by-name/pi/pies/stdlib.patch
deleted file mode 100644
index 13af5cdc8522..000000000000
--- a/pkgs/by-name/pi/pies/stdlib.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/src/pies.c b/src/pies.c
-index 9355d50..9fe6109 100644
---- a/src/pies.c
-+++ b/src/pies.c
-@@ -19,6 +19,7 @@
- #include <configmake.h>
- #include "meta1parse.h"
- #include "grecsasrt.h"
-+#include <stdlib.h>
-
- int preprocess_only;		/* Preprocess config, do nothing more */
- int lint_mode;			/* Test configuration syntax and exit */
-diff --git a/src/piesctl.c b/src/piesctl.c
-index a0ac967..fd6c3e2 100644
---- a/src/piesctl.c
-+++ b/src/piesctl.c
-@@ -14,6 +14,7 @@
-    You should have received a copy of the GNU General Public License
-    along with GNU Pies.  If not, see <http://www.gnu.org/licenses/>. */
-
-+#include <stdlib.h>
- #include <config.h>
- #include <sys/types.h>
- #include <sys/socket.h>
