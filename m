From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] call patches with the right nix
Date: Fri, 08 Aug 2014 03:26:00 +0000
Message-ID: <3491.patch.0a5c6cb81f3d@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/0a5c6cb81f3d8c1ca479a5e8c6e7467198b580f5
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gems.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/gems.nix b/pkgs/development/interpreters/ruby/gems.nix
index 7b9122080b58..59b477b505e7 100644
--- a/pkgs/development/interpreters/ruby/gems.nix
+++ b/pkgs/development/interpreters/ruby/gems.nix
@@ -21,7 +21,7 @@ self = rec {
   # import an attrset full of gems, then override badly behaved ones
   importGems = file: args:
     let
-      patches = callPackage ./patches.nix { gems = builtGems; };
+      patches = callPackage ./patches.nix { inherit ruby; gems = builtGems; };
       preBuilt = callPackage file ({ inherit buildRubyGem; self = builtGems; } // args);
       builtGems = self // (lib.mapAttrs (gem: deriv:
         if patches ? "${gem}"
@@ -60,6 +60,11 @@ self = rec {
     doCheck = false; # check depends on rspec!
   };
 
+  json = buildRubyGem {
+    name = "json-1.8.1";
+    sha256 = "0002bsycvizvkmk1jyv8px1hskk6wrjfk4f7x5byi8gxm6zzn6wn";
+  };
+
   rspec = rspec_3_0;
 
   rspec_3_0 = buildRubyGem {
