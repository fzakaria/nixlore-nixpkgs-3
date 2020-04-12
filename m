From: "Greg Price" <gnprice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] stdenv: use _prepend when adding to installFlags
Date: Sun, 12 Apr 2020 00:44:25 +0000
Message-ID: <85042.patch.c8208b313148@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042/commits/c8208b313148da28d6aebaaaf59e0e0b02ce2f45
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index 6e9636919882..939348b107e5 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -74,10 +74,10 @@ _multioutConfig() {
         --libdir="${!outputLib}"/lib --libexecdir="${!outputLib}"/libexec \
         --localedir="${!outputLib}"/share/locale
 
-    installFlags="\
-        pkgconfigdir=${!outputDev}/lib/pkgconfig \
-        m4datadir=${!outputDev}/share/aclocal aclocaldir=${!outputDev}/share/aclocal \
-        $installFlags"
+    _prepend installFlags \
+        pkgconfigdir="${!outputDev}"/lib/pkgconfig \
+        m4datadir="${!outputDev}"/share/aclocal aclocaldir="${!outputDev}"/share/aclocal
+
 }
 
 
