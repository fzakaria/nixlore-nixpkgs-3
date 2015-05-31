From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] make-bootstrap-tools-cross: Fix the method for determining shared libraries
Date: Sun, 31 May 2015 02:30:33 +0000
Message-ID: <8081.patch.2e3773ac9e8b@nixpkgs.nixlore.dev>
In-Reply-To: <8081@nixpkgs.nixlore.dev>
References: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081/commits/2e3773ac9e8b219c75a987f9fbc83be6b120063c
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index a2d809150115..065fb50c09ff 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -219,7 +219,7 @@ rec {
             done
           done
         }
-        for BIN in $(find $out/bin -type f); do
+        for BIN in $out/bin/* $out/libexec/gcc/*/*/*; do
           echo "Copying libs for bin $BIN"
           copy_libs_in_elf $BIN
         done
