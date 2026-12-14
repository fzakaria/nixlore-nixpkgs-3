From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenvAdapters.useMoldLinker: drop GCC 12 check
Date: Mon, 14 Dec 2026 19:51:21 +0000
Message-ID: <602450.patch.cc87cd989adc@nixpkgs.nixlore.dev>
In-Reply-To: <602450@nixpkgs.nixlore.dev>
References: <602450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602450/commits/cc87cd989adc24dd56579bf1cff0898c80015a50
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index a6cef3632917..0d18c476ee91 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -342,20 +342,14 @@ rec {
         {
           allowedRequisites = null;
           cc = stdenv.cc.override { inherit bintools; };
-          # gcc >12.1.0 supports '-fuse-ld=mold'
-          # the wrap ld above in bintools supports gcc <12.1.0 and shouldn't harm >12.1.0
-          # https://github.com/rui314/mold#how-to-use
         }
-        //
-          lib.optionalAttrs
-            (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12"))
-            {
-              mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
-                env = (args.env or { }) // {
-                  NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
-                };
-              });
-            }
+        // lib.optionalAttrs (stdenv.cc.isClang || stdenv.cc.isGNU) {
+          mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
+            env = (args.env or { }) // {
+              NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
+            };
+          });
+        }
       );
 
   useWildLinker =
