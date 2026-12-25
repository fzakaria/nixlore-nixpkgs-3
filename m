From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpqxx: use meta.cmakeConfigModules, fix its test, use --replace-fail, tag
Date: Fri, 25 Dec 2026 13:45:18 +0000
Message-ID: <607223.patch.cb0a22734444@nixpkgs.nixlore.dev>
In-Reply-To: <607223@nixpkgs.nixlore.dev>
References: <607223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607223/commits/cb0a2273444458008f97e80d9196a63d4e546a0f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpqxx/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index cf894fe6a824..d894383e1eba 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -19,7 +19,7 @@
   src = fetchFromGitHub {
     owner = "jtv";
     repo = "libpqxx";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-A33Z6xSIReYHHS3KerBSDTuo59tixduxXVEMfa/2I7A=";
   };
 
@@ -31,7 +31,7 @@
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ libpq ];
+  propagatedBuildInputs = [ libpq ];
 
   nativeCheckInputs = [
     postgresql
@@ -45,11 +45,11 @@
   postInstall = ''
     # cmake somehow messes up that file so make it manually
     substitute ../libpqxx.pc.in $out/lib/pkgconfig/libpqxx.pc \
-      --subst-var-by prefix ${placeholder "out"} \
-      --subst-var-by exec_prefix ${placeholder "out"} \
-      --subst-var-by libdir ${placeholder "out"}/lib \
-      --subst-var-by includedir ${placeholder "dev"}/include \
-      --subst-var-by VERSION ${lib.escapeShellArg finalAttrs.version}
+      --replace-fail "@prefix@" ${placeholder "out"} \
+      --replace-fail "@exec_prefix@" ${placeholder "out"} \
+      --replace-fail "@libdir@" ${placeholder "out"}/lib \
+      --replace-fail "@includedir@" ${placeholder "dev"}/include \
+      --replace-fail "@VERSION@" ${lib.escapeShellArg finalAttrs.version}
   '';
 
   checkPhase = ''
@@ -66,10 +66,7 @@
 
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-    cmake-config = testers.hasCmakeConfigModules {
-      package = finalAttrs.finalPackage;
-      moduleNames = [ "libpqxx" ];
-    };
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
   };
 
   meta = {
@@ -80,6 +77,7 @@
     license = lib.licenses.bsd3;
     maintainers = [ ];
     pkgConfigModules = [ "libpqxx" ];
+    cmakeConfigModules = [ "libpqxx" ];
     platforms = lib.platforms.unix;
   };
 })
