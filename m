From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] stdenv: define hasStaticPie for platforms
Date: Sat, 26 Dec 2026 18:21:14 +0000
Message-ID: <607723.patch.08f00c90fc12@nixpkgs.nixlore.dev>
In-Reply-To: <607723@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723/commits/08f00c90fc12d227784ff05f42a1a8a2e63ed557
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would have been helpful to catch the mistake of
https://github.com/NixOS/nixpkgs/pull/597236 that produced
https://github.com/NixOS/nixpkgs/issues/606625 .
---
 lib/systems/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d83906ae8c99..8f0597379872 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -318,6 +318,17 @@ let
         # has the `staticMarker`.
         isStatic = final.isWasi || final.isRedox;
 
+        # It is important that hasStaticPie==false when gcc's `*link:` spec for
+        # the target has no `%{static-pie:...}` case.  Targets that define their
+        # own LINK_SPEC rather than using GNU_USER_TARGET_LINK_SPEC only ever
+        # test `static`, so `-static-pie` passes neither `-Bstatic` nor
+        # `--no-dynamic-linker` and the linker silently emits a *dynamically*
+        # linked executable; non-ELF targets (MinGW, Cygwin) don't implement
+        # `-static-pie` at all.  As with `hasSharedLibraries`, the toolchain
+        # accepts the flag and produces a silently wrong build product instead
+        # of failing, so this has to be known ahead of time.
+        hasStaticPie = with final; isElf && !(isAarch32 || isMips || isSparc || isM68k);
+
         # Just a guess, based on `system`
         inherit
           (
