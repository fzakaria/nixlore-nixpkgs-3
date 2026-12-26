From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/wrappers: add -static-pie only when needed
Date: Sat, 26 Dec 2026 18:21:15 +0000
Message-ID: <607723.patch.4e073ba871c1@nixpkgs.nixlore.dev>
In-Reply-To: <607723@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723/commits/4e073ba871c120085996ddbaea6e36bfd7e20412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://github.com/NixOS/nixpkgs/issues/606625
---
 nixos/modules/security/wrappers/wrapper.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index aeacf4389cee..68270e4c7b6e 100644
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ b/nixos/modules/security/wrappers/wrapper.nix
@@ -35,8 +35,12 @@ stdenv.mkDerivation {
   installPhase =
     # Until something like https://github.com/NixOS/nixpkgs/pull/515233 is
     # done, hack in static-pie for ASLR. -static is typically appended to in
-    # makeStaticBinaries adapter, so override it entirely.
-    lib.optionalString (stdenv.hostPlatform.isStatic) ''
+    # makeStaticBinaries adapter, so override it entirely. Only on platforms
+    # whose gcc `*link:` spec implements static-pie, hence the hasStaticPie
+    # guard: elsewhere this replaces the adapter's -static with a flag the spec
+    # ignores, and the wrapper silently comes out dynamically linked (see the
+    # check below).
+    lib.optionalString (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasStaticPie) ''
       export NIX_CFLAGS_LINK="-static-pie"
     ''
     + ''
