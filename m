From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] make-bootstrap-tools-cross: Add strangely missing rpath for libmpc
Date: Sun, 31 May 2015 02:30:34 +0000
Message-ID: <8081.patch.b32f310584a1@nixpkgs.nixlore.dev>
In-Reply-To: <8081@nixpkgs.nixlore.dev>
References: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081/commits/b32f310584a1b8b4976abf0a1a6c79597f102148
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index 065fb50c09ff..de481bacf5c3 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -195,7 +195,7 @@ rec {
           LIBS="$(echo "$RELF" | grep 'Shared library' | sed 's,.*\[\([^]]*\)\].*,\1,')"
           for LIB in $LIBS; do
             # Find the libraries on the system
-            for LIBPATH in $(echo "$RPATH" | tr ':' ' '); do
+            for LIBPATH in $(echo "$RPATH:${libmpc}/lib" | tr ':' ' '); do
               if [ -f "$LIBPATH/$LIB" ]; then
                 LIB="$LIBPATH/$LIB"
                 break
