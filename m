From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] busybox: enable structuredAttrs
Date: Tue, 24 Nov 2026 14:52:48 +0000
Message-ID: <592610.patch.08536c343256@nixpkgs.nixlore.dev>
In-Reply-To: <592610@nixpkgs.nixlore.dev>
References: <592610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592610/commits/08536c343256cf7aeeee6fde2dd175a4bea0623a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/busybox/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bu/busybox/package.nix b/pkgs/by-name/bu/busybox/package.nix
index a5afbcb92b2c..2e9720b66340 100644
--- a/pkgs/by-name/bu/busybox/package.nix
+++ b/pkgs/by-name/bu/busybox/package.nix
@@ -196,11 +196,19 @@ stdenv'.mkDerivation (finalAttrs: {
     runHook postConfigure
   '';
 
-  postConfigure = lib.optionalString (useMusl && stdenv.hostPlatform.libc != "musl") ''
-    makeFlagsArray+=("CC=${stdenv'.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
-  '';
-
-  makeFlags = [ "SKIP_STRIP=y" ];
+  makeFlags = [
+    "SKIP_STRIP=y"
+  ]
+  ++ lib.optional (useMusl && stdenv.hostPlatform.libc != "musl") (
+    # Yes, this is one list element
+    lib.concatStringsSep " " [
+      "CC=${stdenv'.cc.targetPrefix}cc"
+      "-isystem"
+      "${musl.dev}/include"
+      "-B${musl}/lib"
+      "-L${musl}/lib"
+    ]
+  );
 
   postInstall = ''
     sed -e '
@@ -289,6 +297,8 @@ stdenv'.mkDerivation (finalAttrs: {
     });
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tiny versions of common UNIX utilities in a single small executable";
     homepage = "https://busybox.net/";
