From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lib: Add bootstrapping stage
Date: Thu, 29 Nov 2018 06:14:20 +0000
Message-ID: <51213.patch.5eeeb4722baa@nixpkgs.nixlore.dev>
In-Reply-To: <51213@nixpkgs.nixlore.dev>
References: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213/commits/5eeeb4722baa1ef5cf43a1d5d76400154a4a5d80
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The definition of `makeExtensible` is about to become more involved,
such that we cannot just get it out of one file. As such, we first need
to construct a non-overridable version of the library to get it, and
then construct the final overridable version of the library.
---
 lib/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 239a1c703307..76dacdff8953 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -4,10 +4,11 @@
  * for new functions in `./tests.nix'.
  */
 let
+  bootstrapLib = mkLib bootstrapLib;
 
-  inherit (import ./fixed-points.nix {}) makeExtensible;
+  lib = bootstrapLib.makeExtensible mkLib;
 
-  lib = makeExtensible (self: let
+  mkLib = self: let
     callLibs = file: import file { lib = self; };
   in with self; {
 
@@ -135,5 +136,5 @@ let
       mergeAttrsNoOverride mergeAttrByFunc mergeAttrsByFuncDefaults
       mergeAttrsByFuncDefaultsClean mergeAttrBy prepareDerivationArgs
       nixType imap overridableDelayableArgs;
-  });
+  };
 in lib
