From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] buildLuarocksPackage: allow overrides via overrideLuarocksAttrs
Date: Sat, 09 May 2020 14:54:58 +0000
Message-ID: <87394.patch.e13bd4967587@nixpkgs.nixlore.dev>
In-Reply-To: <87394@nixpkgs.nixlore.dev>
References: <87394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87394/commits/e13bd49675871943e171dd64bff8faad04092bf2
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 7cf47c26c6fc..b71157362454 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -56,10 +56,11 @@ let
 
   buildLuaApplication = args: buildLuarocksPackage ({namePrefix="";} // args );
 
-  buildLuarocksPackage = with pkgs.lib; makeOverridable(callPackage ../development/interpreters/lua-5/build-lua-package.nix {
-    inherit toLuaModule;
-    inherit lua;
-  });
+  buildLuarocksPackage = lib.makeOverridableWithName "overrideLuarocksAttrs"
+    (callPackage ../development/interpreters/lua-5/build-lua-package.nix {
+      inherit toLuaModule;
+      inherit lua;
+    });
 in
 with self; {
 
