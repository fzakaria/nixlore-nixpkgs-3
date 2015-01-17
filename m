From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] haskell-ng: add more tools to our help function library
Date: Sat, 17 Jan 2015 11:01:28 +0000
Message-ID: <5812.patch.e4a68f0b98c2@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/e4a68f0b98c28319913a4f2104ddb0524262f390
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/lib.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 68750fbb135a..121508488e9f 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -27,4 +27,19 @@ rec {
 
   markBroken = drv: overrideCabal (drv: { broken = true; });
 
+  enableLibraryProfiling = drv: overrideCabal drv (drv: { enableLibraryProfiling = true; });
+  disableLibraryProfiling = drv: overrideCabal drv (drv: { enableLibraryProfiling = false; });
+
+  enableSharedExecutables = drv: overrideCabal drv ( { enableSharedExecutables = true; });
+  disableSharedExecutables = drv: overrideCabal drv ( { enableSharedExecutables = false; });
+
+  enableSharedLibraries = drv: overrideCabal drv (drv: { enableSharedLibraries = true; });
+  disableSharedLibraries = drv: overrideCabal drv (drv: { enableSharedLibraries = false; });
+
+  enableSplitObjs = drv: overrideCabal drv (drv: { enableSplitObjs = true; });
+  disableSplitObjs = drv: overrideCabal drv (drv: { enableSplitObjs = false; });
+
+  enableStaticLibraries = drv: overrideCabal drv (drv: { enableStaticLibraries = true; });
+  disableStaticLibraries = drv: overrideCabal drv (drv: { enableStaticLibraries = false; });
+
 }
