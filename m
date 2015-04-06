From: "Andrey Arapov" <arno@nixaid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cron: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 15:17:52 +0000
Message-ID: <7210.patch.1b238798cfe6@nixpkgs.nixlore.dev>
In-Reply-To: <7210@nixpkgs.nixlore.dev>
References: <7210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7210/commits/1b238798cfe6194d779b3f44ca0511a6bc795729
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/cron/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/system/cron/default.nix b/pkgs/tools/system/cron/default.nix
index 998be45d9c64..b6a130576181 100644
--- a/pkgs/tools/system/cron/default.nix
+++ b/pkgs/tools/system/cron/default.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation {
     substituteInPlace Makefile --replace ' -o root' ' ' --replace 111 755
     makeFlags="DESTROOT=$out"
 
+    makeFlagsArray=(
+      CFLAGS="-g -I. -fPIE -fstack-protector-all --param ssp-buffer-size=4 -O2 -D_FORTIFY_SOURCE=2"
+      LDFLAGS="-pie -z relro -z now"
+    )
+
     # We want to ignore the $glibc/include/paths.h definition of
     # sendmail path
     echo "#undef _PATH_SENDMAIL" >> pathnames.h
