From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systems/parse.nix: use split builtin if available
Date: Tue, 24 Sep 2019 15:24:00 +0000
Message-ID: <69361.patch.6e286417fc49@nixpkgs.nixlore.dev>
In-Reply-To: <69361@nixpkgs.nixlore.dev>
References: <69361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69361/commits/6e286417fc49be248c687e224aeab4efeeffa43e
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a little bit more efficient.
---
 lib/systems/parse.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 5e12df32ffdd..3f293bd1fdaa 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -431,7 +431,10 @@ rec {
 
   in mkSystem parsed;
 
-  mkSystemFromString = s: mkSystemFromSkeleton (mkSkeletonFromList (lib.splitString "-" s));
+  splitConfig = s: if builtins ? split then builtins.filter builtins.isString (builtins.split "-" s)
+                   else lib.splitString "-" s;
+
+  mkSystemFromString = s: mkSystemFromSkeleton (mkSkeletonFromList (splitConfig s));
 
   doubleFromSystem = { cpu, kernel, abi, ... }:
     /**/ if abi == abis.cygnus       then "${cpu.name}-cygwin"
