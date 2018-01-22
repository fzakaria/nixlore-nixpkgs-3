From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] flex: Don't disable static while cross-compiling flex
Date: Mon, 22 Jan 2018 22:52:50 +0000
Message-ID: <34170.patch.715fcb426671@nixpkgs.nixlore.dev>
In-Reply-To: <34170@nixpkgs.nixlore.dev>
References: <34170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34170/commits/715fcb4266710ca83991a1613d6cda3843183661
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linux-pam appears to rely on this while cross-compiling.

(cherry picked from commit 4009dd163ac30cd25833bf7eb19b5e26e75c474f)
---
 pkgs/development/tools/parsing/flex/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
index 55fe7db80077..0b4312966114 100644
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ b/pkgs/development/tools/parsing/flex/default.nix
@@ -39,6 +39,9 @@ stdenv.mkDerivation rec {
       export ac_cv_func_malloc_0_nonnull=yes
       export ac_cv_func_realloc_0_nonnull=yes
     '';
+
+    # linux-pam derivation relies on static archive
+    dontDisableStatic = true;
   };
 
   meta = {
