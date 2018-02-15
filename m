From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] Drop "isGlibc", but keep isMusl.
Date: Thu, 15 Feb 2018 23:04:25 +0000
Message-ID: <35021.patch.f090bbb248c5@nixpkgs.nixlore.dev>
In-Reply-To: <35021@nixpkgs.nixlore.dev>
References: <35021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35021/commits/f090bbb248c547c0aa883c46253c62050b5c797a
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnu "abi" doesn't mean glibc (mingw, apparently).
---
 lib/systems/default.nix | 3 +--
 lib/systems/inspect.nix | 1 -
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index ffd14b4e85b9..0729cc7ef293 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -26,8 +26,7 @@ rec {
       libc =
         /**/ if final.isDarwin then "libSystem"
         else if final.isMinGW  then "msvcrt"
-        else if final.isLinux && final.isGlibc then "glibc"
-        else if final.isLinux && final.isMusl  then "musl"
+        else if final.isMusl  then "musl"
         else if final.isLinux /* default */    then "glibc"
         # TODO(@Ericson2314) think more about other operating systems
         else                        "native/impure";
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 487729423a1a..0fce5254dcb4 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -35,7 +35,6 @@ rec {
     MinGW        = { kernel = kernels.windows; abi = abis.gnu; };
 
     Musl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf ];
-    Glibc        = with abis; map (a: { abi = a; }) [ gnu gnueabi gnueabihf ];
   };
 
   matchAnyAttrs = patterns:
