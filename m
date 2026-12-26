From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/wrappers: add -static-pie only for selected platforms
Date: Sat, 26 Dec 2026 18:21:14 +0000
Message-ID: <607723.patch.877db5c8d8ab@nixpkgs.nixlore.dev>
In-Reply-To: <607723@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723/commits/877db5c8d8ab8cbd5709e3e5cb91179a5aba317a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://github.com/NixOS/nixpkgs/issues/606625
---
 nixos/modules/security/wrappers/wrapper.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index aeacf4389cee..f5a11068b25a 100644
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
