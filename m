From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] zls_0_14: drop
Date: Mon, 14 Dec 2026 19:41:12 +0000
Message-ID: <602442.patch.6221152dc35e@nixpkgs.nixlore.dev>
In-Reply-To: <602442@nixpkgs.nixlore.dev>
References: <602442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602442/commits/6221152dc35ec5c3eb58b524c024a358e3f82574
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/zls/default.nix | 20 --------------------
 pkgs/top-level/aliases.nix             |  1 +
 pkgs/top-level/all-packages.nix        |  1 -
 3 files changed, 1 insertion(+), 21 deletions(-)

diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
index 80030f552b32..4380d4e8eff2 100644
--- a/pkgs/development/tools/zls/default.nix
+++ b/pkgs/development/tools/zls/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  zig_0_14,
   zig_0_15,
   zig_0_16,
   zig_0_17,
@@ -36,25 +35,6 @@ let
   };
 in
 lib.mapAttrs (_: extension: stdenv.mkDerivation (lib.extends common extension)) {
-  zls_0_14 = finalAttrs: {
-    version = "0.14.0";
-
-    src = fetchFromGitHub {
-      owner = "zigtools";
-      repo = "zls";
-      tag = finalAttrs.version;
-      fetchSubmodules = true;
-      hash = "sha256-A5Mn+mfIefOsX+eNBRHrDVkqFDVrD3iXDNsUL4TPhKo=";
-    };
-
-    zigDeps = zig_0_14.fetchDeps {
-      inherit (finalAttrs) src pname version;
-      hash = "sha256-5ub+AA2PYuHrzPfouii/zfuFmQfn6mlMw4yOUDCw3zI=";
-    };
-
-    nativeBuildInputs = [ zig_0_14 ];
-  };
-
   zls_0_15 = finalAttrs: {
     version = "0.15.1";
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 17a0c4662314..aaafbd61ef0b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3499,6 +3499,7 @@ mapAliases {
   zinc = throw "'zinc' has been renamed to/replaced by 'zincsearch'"; # Converted to throw 2025-10-27
   zint = throw "'zint' has been renamed to/replaced by 'zint-qt'"; # Converted to throw 2025-10-27
   zkfuse = throw "'zkfuse' has been removed as it was unmaintained"; # Added 2026-07-20
+  zls_0_14 = throw "'zls_0_14' has been removed as it depended on Zig 0.14"; # Added 2026-12-14
   zmkBATx = warnAlias "'zmkBATx' has been renamed to 'zmkbatx'" zmkbatx; # Added 2026-02-18
   zombietrackergps = throw "'zombietrackergps' has been dropped, as it depends on KDE Gear 5 and is unmaintained"; # Added 2025-08-20
   zotero-beta = throw "'zotero-beta' has been removed. Use 'zotero' instead."; # Added 2026-03-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 454825fca2da..5e0472e50140 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6144,7 +6144,6 @@ with pkgs;
   zigStdenv = if stdenv.cc.isZig then stdenv else lowPrio zig.passthru.stdenv;
 
   inherit (callPackages ../development/tools/zls { })
-    zls_0_14
     zls_0_15
     zls_0_16
     zls_0_17
