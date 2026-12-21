From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pcloud: 2.3.1 -> 2.4.0
Date: Mon, 21 Dec 2026 12:30:45 +0000
Message-ID: <605496.patch.e537e5b2019f@nixpkgs.nixlore.dev>
In-Reply-To: <605496@nixpkgs.nixlore.dev>
References: <605496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605496/commits/e537e5b2019f841a987cab1bfbdaf28679bf680f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done:

- update path of removed unneeded koffi-linux-x64 "dependency" to appease
  patchelf
- remove the openbsd_x64 part as it got removed upstream

upstream changelog:

> 2.4.0(24/11/2026)
> Added support for ARM64 Linux architectures.
> Fixed an issue related to repeated file manager restart prompts for some users.
> Updated the Electron framework to the latest version, v44.8.0.
> Added minor performance improvements and optimizations.
> 'Unlink account' feature was added to Settings that allows you to easily disconnect your pCloud Drive account from the current device.
> ARM64 version: Download

(cherry picked from commit 1cdb2e44cd4e423e067efd1efae75707ea70100a)
---
 pkgs/by-name/pc/pcloud/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 72ef6f2a22f5..1f1eebf3ed3f 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -41,13 +41,13 @@
 
 let
   pname = "pcloud";
-  version = "2.3.1";
-  code = "XZtJmbJZp6YyRQOCSjbAwPVct6fTXJloyHhy";
+  version = "2.4.0";
+  code = "XZxnkBJZl1Cu2pLVUPL944b0yzLvRfTxgQy7";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-MrEuAwKsGXHwTr7garKLN0OQYkqRji/RxN/DACKcLa0=";
+    hash = "sha256-+k9gh/FxQ/f8UL2g0STT/oG6DN9flwCjrk24HSQGydY=";
   };
 
 in
@@ -93,8 +93,7 @@ stdenv.mkDerivation {
     # Remove random stuff that causes patchelf to complain about missing deps
     # that are not, in fact, missing deps, because those files don't get
     # executed in the first place
-    rm app/resources/app.asar.unpacked/node_modules/koffi/build/koffi/musl_x64/koffi.node
-    rm app/resources/app.asar.unpacked/node_modules/koffi/build/koffi/openbsd_x64/koffi.node
+    rm app/resources/app.asar.unpacked/node_modules/@koromix/koffi-linux-x64/musl_x64/koffi.node
 
     # Adjust the directory structure, so that `.desktop` etc. files are detected
     mkdir bin
