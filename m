From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] nixos/wrappers: add -static-pie only for selected platforms
Date: Thu, 24 Dec 2026 09:07:20 +0000
Message-ID: <606823.patch.3464e925dce9@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/3464e925dce94c974cc506bfcb7caf88c6ad57bd
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090720.2Egp8boWNg89keU3nUne4UIdzKk8maaKKwwlaNTBkZQ@z>

Fix https://github.com/NixOS/nixpkgs/issues/606625
---
 nixos/modules/security/wrappers/wrapper.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index ae949ba859f7..6361715db554 100644
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ b/nixos/modules/security/wrappers/wrapper.nix
@@ -35,8 +35,10 @@ stdenv.mkDerivation {
   installPhase =
     # Until something like https://github.com/NixOS/nixpkgs/pull/515233 is
     # done, hack in static-pie for ASLR. -static is typically appended to in
-    # makeStaticBinaries adapter, so override it entirely.
-    lib.optionalString (stdenv.hostPlatform.isStatic) ''
+    # makeStaticBinaries adapter, so override it entirely. `-static-pie` is
+    # enabled only for systems we are sure support PIEs. armv7l for sure
+    # doesn't support.
+    lib.optionalString (with stdenv.hostPlatform; isStatic && (isAarch64 || isx86)) ''
       export NIX_CFLAGS_LINK="-static-pie"
     ''
     + ''
