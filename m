From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] glibc: disable stackprotector hardening
Date: Tue, 09 Feb 2016 15:46:58 +0000
Message-ID: <12895.patch.83bf03e1a361@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/83bf03e1a361740ba07bde619628e110db67d891
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 3ddc37af44da..7bbf5562f7c2 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -165,7 +165,8 @@ stdenv.mkDerivation ({
 
   preBuild = lib.optionalString withGd "unset NIX_DONT_SET_RPATH";
 
-  hardening_stackprotector = name != "glibc-locales";
+  # FIXME needs gcc 4.9 in bootstrap tools
+  hardening_stackprotector = false;
 
   meta = {
     homepage = http://www.gnu.org/software/libc/;
