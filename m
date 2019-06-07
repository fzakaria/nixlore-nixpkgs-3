From: "Walter Franzini" <walter.franzini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] disable stackprotector on target platform musl32
Date: Fri, 07 Jun 2019 08:28:14 +0000
Message-ID: <62817.patch.db5d5e2c7d89@nixpkgs.nixlore.dev>
In-Reply-To: <62817@nixpkgs.nixlore.dev>
References: <62817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62817/commits/db5d5e2c7d893dd77157a8ed98cd47e1d6b8ee5f
X-GitHub-Login: wfranzini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index cf2d38cd9978..91e6c6da94ce 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -343,7 +343,9 @@ stdenv.mkDerivation {
       hardening_unsupported_flags+=" stackprotector pic"
     '' + optionalString (targetPlatform.libc == "newlib") ''
       hardening_unsupported_flags+=" stackprotector fortify pie pic"
-    '' + optionalString targetPlatform.isNetBSD ''
+      '' + optionalString (targetPlatform.libc == "musl" && targetPlatform.isi686) ''
+      hardening_unsupported_flags+=" stackprotector"
+      '' + optionalString targetPlatform.isNetBSD ''
       hardening_unsupported_flags+=" stackprotector fortify"
     ''
 
