From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/54] xen: use meta.pkgConfigModules
Date: Fri, 25 Dec 2026 13:44:44 +0000
Message-ID: <607221.patch.0021e0ae4d5b@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/0021e0ae4d5b2131d17bb12c6e54f4f54debf595
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134444.sjYeBop9CzVnbaaWAZGz3WU05xiDwqHpoaTi1WRi9K8@z>

---
 pkgs/by-name/xe/xen/package.nix | 36 ++++++++++++++++-----------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 4234be87df38..4bdd3ad65da4 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -446,24 +446,6 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       pkg-config = testers.hasPkgConfigModules {
         package = finalAttrs.finalPackage;
-        moduleNames = [
-          "xencall"
-          "xencontrol"
-          "xendevicemodel"
-          "xenevtchn"
-          "xenforeignmemory"
-          "xengnttab"
-          "xenguest"
-          "xenhypfs"
-          "xenlight"
-          "xenmanage"
-          "xenstat"
-          "xenstore"
-          "xentoolcore"
-          "xentoollog"
-          "xenvchan"
-          "xlutil"
-        ];
       };
     };
   };
@@ -513,5 +495,23 @@ stdenv.mkDerivation (finalAttrs: {
 
     platforms = [ isLinux ];
     badPlatforms = [ isAarch64 ];
+    pkgConfigModules = [
+      "xencall"
+      "xencontrol"
+      "xendevicemodel"
+      "xenevtchn"
+      "xenforeignmemory"
+      "xengnttab"
+      "xenguest"
+      "xenhypfs"
+      "xenlight"
+      "xenmanage"
+      "xenstat"
+      "xenstore"
+      "xentoolcore"
+      "xentoollog"
+      "xenvchan"
+      "xlutil"
+    ];
   };
 })
